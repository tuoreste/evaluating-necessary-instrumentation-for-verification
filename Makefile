# basic environment dependencies

SHELL := /bin/bash
BUILD_LOG := cover-build.log

.DEFAULT_GOAL := help

EXTERNAL_DIR := external
COVER_REPO := CoVer
BUGBENCH_REPO := mpi-bugbench

COVER_URL ?= https://github.com/tudasc/CoVer.git
BUGBENCH_URL ?= https://git-ce.rwth-aachen.de/hpc-public/mpi-bugbench.git

LULESH_REPO := LULESH
LULESH_BUILD ?= https://github.com/LLNL/LULESH.git
LULESH_BUILD_DIR ?= /tmp/lulesh-build
COVER_PREFIX ?= /opt/cover

COVERLANG_REPO := CoVerLang
COVERLANG_URL ?= https://github.com/tudasc/CoVerLang.git
COVERLANG_REV ?= 57ed46f

.PHONY: help check start sources deps build cover-source bugbench-source errors shell pass clean clean-all demo-driver demo-own-tests demo-bugbench lulesh-source lulesh-build lulesh-ir lulesh-cover lulesh-baseline lulesh-timing coverlang-parser

BUILD_JOBS ?= 1

LULESH_RANKS ?= 8
LULESH_SIZE ?= 5

help:
	@printf '%s\n' \
	'Available commands:' \
	'	make help		Show commands' \
	'	make check		Check host requirements' \
	'	make start		Start project setup' \
	'	make pass		Build the LLVM pass' \
	'	make sources	Clone missing external repositories'

check:
	@printf "Operating System: "; uname -s
	@for tool in git docker; do \
		if ! command -v $$tool >/dev/null 2>&1; then \
			echo "Please install $$tool"; exit 1; \
		fi; \
		echo "$$tool: installed"; \
	done
	@docker info >/dev/null 2>&1 || { \
		echo "Please start Docker"; exit 1; \
	}
	@docker buildx version >/dev/null 2>&1 || { \
		echo "Docker Buildx missing or broken."; \
		echo "Please install or repair Docker Buildx."; \
		exit 1; \
	}
	@echo "Dependencies OK"

sources:
	@missing=0; \
	if [ ! -d "$(EXTERNAL_DIR)/$(COVER_REPO)/.git" ]; then \
		echo "CoVer missing. Clone with:"; \
		echo "git clone --recurse-submodules $(COVER_URL) $(EXTERNAL_DIR)/$(COVER_REPO)"; \
		missing=1; \
	else \
		echo "CoVer: found"; \
	fi; \
	if [ ! -d "$(EXTERNAL_DIR)/$(BUGBENCH_REPO)/.git" ]; then \
		echo "MPI-BugBench missing. Clone with:"; \
		echo "git clone $(BUGBENCH_URL) $(EXTERNAL_DIR)/$(BUGBENCH_REPO)"; \
		missing=1; \
	else \
		echo "MPI-BugBench: found"; \
	fi; \
	if [ -e "$(EXTERNAL_DIR)/$(LULESH_REPO)/.git" ]; then \
		echo "LULESH: found"; \
	else \
		echo "LULESH missing. Clone with: make lulesh-source"; \
	fi; \
	[ $$missing -eq 0 ]
	@if git -C "$(EXTERNAL_DIR)/$(COVER_REPO)" submodule status | grep -q '^-'; then \
		echo "CoVer submodules missing. Run:"; \
		echo "git -C $(EXTERNAL_DIR)/$(COVER_REPO) submodule update --init --recursive"; \
		exit 1; \
	fi

lulesh-source:
	@if [ -e "$(EXTERNAL_DIR)/$(LULESH_REPO)/.git" ]; then \
		echo "LULESH: found"; \
	else \
		mkdir -p "$(EXTERNAL_DIR)" && \
		git clone "$(LULESH_BUILD)" "$(EXTERNAL_DIR)/$(LULESH_REPO)"; \
	fi

lulesh-build:
	mkdir -p "$(LULESH_BUILD_DIR)"
	mpicxx -O0 -g -fPIC -DUSE_MPI=1 "$(EXTERNAL_DIR)/$(LULESH_REPO)"/*.cc -o "$(LULESH_BUILD_DIR)/lulesh"

lulesh-ir:
	mkdir -p "$(LULESH_BUILD_DIR)/bitcode"
	@set -e; \
	modules=(); \
	for src in "$(EXTERNAL_DIR)/$(LULESH_REPO)"/*.cc; do \
		name=$$(basename "$$src" .cc); \
		bc="$(LULESH_BUILD_DIR)/bitcode/$$name.bc"; \
		mpicxx -O0 -g -fPIC -DUSE_MPI=1 -emit-llvm -c \
			-Xclang -disable-O0-optnone \
			-I"$(COVER_PREFIX)/include" \
			-include "$(COVER_PREFIX)/include/mpi_contracts.h" \
			"$$src" -o "$$bc"; \
		modules+=("$$bc"); \
	done; \
	llvm-link "$${modules[@]}" -o "$(LULESH_BUILD_DIR)/lulesh-linked.bc"

lulesh-cover: lulesh-ir
	opt --load-pass-plugin="$(COVER_PREFIX)/lib/DSA.so" \
		--load-pass-plugin="$(COVER_PREFIX)/lib/CoVerPlugin.so" \
		-passes='function(sroa),instrumentIntrinsics,contractVerifierPreCall,contractVerifierPostCall,contractVerifierRelease,contractVerifierParam,contractVerifierAlloc,contractPostProcess,instrumentContracts' \
		-cover-instrument-type=full -S "$(LULESH_BUILD_DIR)/lulesh-linked.bc" \
		-o "$(LULESH_BUILD_DIR)/full.ll" >"$(LULESH_BUILD_DIR)/static.log" 2>&1
	COVER_PREFIX="$(COVER_PREFIX)" scripts/cover/link_ir.sh --linker mpicxx \
		"$(LULESH_BUILD_DIR)/full.ll" "$(LULESH_BUILD_DIR)/lulesh-cover"

lulesh-baseline: lulesh-cover
	PYTHONPATH=scripts/cover python3 -B -c \
		'import sys; from pathlib import Path; from cover_ir import count_callbacks; print(count_callbacks(Path(sys.argv[1])))' \
		"$(LULESH_BUILD_DIR)/full.ll"
	cd "$(LULESH_BUILD_DIR)" && \
		mpiexec --allow-run-as-root --oversubscribe -n "$(LULESH_RANKS)" \
			./lulesh-cover -s "$(LULESH_SIZE)" >runtime.log 2>&1
	@grep -E 'Run completed|Problem size|MPI tasks|Iteration count' "$(LULESH_BUILD_DIR)/runtime.log"
	@if grep -F 'Contract violation detected' "$(LULESH_BUILD_DIR)/runtime.log"; then \
		exit 1; \
	else \
		echo "No runtime violation"; \
	fi

lulesh-timing: lulesh-build lulesh-cover
	@set -e; \
	cd "$(LULESH_BUILD_DIR)"; \
	for trial in 1 2 3; do \
		for exe in lulesh lulesh-cover; do \
			log="$$exe-$$trial.log"; \
			timing="$$exe-$$trial.time"; \
			{ time -p mpiexec --allow-run-as-root --oversubscribe -n "$(LULESH_RANKS)" \
				"./$$exe" -s "$(LULESH_SIZE)" >"$$log" 2>&1; } 2>"$$timing"; \
			grep -q '^Run completed:' "$$log"; \
			if grep -F 'Contract violation detected' "$$log"; then exit 1; fi; \
			printf '%s run %s: ' "$$exe" "$$trial"; \
			grep '^real ' "$$timing"; \
		done; \
	done

start: build
	@echo "Environment ready."

build: check sources
	@mkdir -p docker
	@sed \
		-e 's/make -j8 install/make -j$(BUILD_JOBS) install/' \
		-e 's/--target install -j$$/--target install -j$(BUILD_JOBS)/' \
		$(EXTERNAL_DIR)/$(COVER_REPO)/Dockerfile \
		> docker/CoVer.Dockerfile
			@printf '\nRUN apt-get update && apt-get install -y --no-install-recommends ninja-build && rm -rf /var/lib/apt/lists/*\n' >> docker/CoVer.Dockerfile
	@set -o pipefail; \
	docker buildx build --load --progress=plain \
		-t cover-lab \
		-f docker/CoVer.Dockerfile \
		$(EXTERNAL_DIR)/$(COVER_REPO) \
		2>&1 | tee $(BUILD_LOG)
	@echo "CoVer built successfully."

pass: check
	@docker run --rm \
		-v "$(CURDIR):/workspace" \
		-w /workspace \
		cover-lab:latest \
		bash -lc 'cmake -G Ninja -S pass -B pass/build -DLLVM_DIR="$$(llvm-config --cmakedir)" && cmake --build pass/build'

errors:
	@test -f $(BUILD_LOG) || { echo "No build log found."; exit 1; }
	@grep -Ein -C 3 'error|failed|killed|out of memory' $(BUILD_LOG) || true

clean:
	@if docker image inspect cover-lab:latest >/dev/null 2>&1; then \
		docker image rm cover-lab:latest; \
	else \
		echo "CoVer image already removed."; \
	fi

clean-all:
	@echo "WARNING: This will prune ALL unused Docker containers,"
	@echo "images, networks, build cache, and volumes."
	@echo "This affects ALL Docker projects, not just this project!"
	@printf "Are you sure? [y/N] "; \
	read answer; \
	if [ "$$answer" = "y" ]; then \
		docker system prune -a --volumes -f; \
	else \
		echo "Cleanup cancelled."; \
	fi

# inside the project

shell: check
	@docker run --rm -it -v "$(CURDIR):/workspace" -w /workspace cover-lab:latest bash


DEMO_SRC ?= tests/data-race-read/irecv-read-before-wait.buggy.c
BUGBENCH_BATCH ?= 0

demo-driver:
	@set -e; \
	work=$$(mktemp -d /tmp/cover-driver.XXXXXX); \
	echo "Files: $$work"; \
	scripts/cover/cover_ir.sh "$(DEMO_SRC)" "$$work" full >"$$work/build.log"; \
	python3 -B scripts/driver.py "$$work/full.ll" 2>"$$work/pass.log"

demo-own-tests:
	@set -e; \
	work=$$(mktemp -d /tmp/cover-tests.XXXXXX); \
	echo "Logs: $$work"; \
	for name in three-buffers.buggy three-buffers.correct one-buffer.buggy one-buffer.correct; do \
		out="$$work/$$name"; \
		mkdir -p "$$out"; \
		scripts/cover/cover_ir.sh "tests/multi-error/$$name.c" "$$out" full >"$$out/build.log"; \
		(cd "$$out" && mpiexec --allow-run-as-root -n 2 ./full.exe >runtime.log 2>&1); \
		echo "=== $$name"; \
		if grep -q 'Contract violation detected' "$$out/runtime.log"; then \
			grep -oE 'Contract violation detected|Local Data Race - Local (read|write)|Reference: .*:[0-9]+' \
				"$$out/runtime.log" | sort -u; \
		else \
			echo "No runtime violation"; \
		fi; \
	done

demo-bugbench:
	@set -e; \
	work=$$(mktemp -d /tmp/cover-bugbench.XXXXXX); \
	bench="$$work/cases"; \
	echo "Logs: $$work"; \
	(cd "$(EXTERNAL_DIR)/$(BUGBENCH_REPO)" && \
		python3 -B scripts/generate.py --level 1 --outpath "$$bench") >"$$work/generate.log" 2>&1 \
		|| { tail -n 20 "$$work/generate.log"; exit 1; }; \
	if [ "$(BUGBENCH_BATCH)" = 1 ]; then \
		python3 -B scripts/bugbench/run_cover.py "$$bench" "$$work/run" \
			--batch --summary "$$work/summary.csv"; \
	else \
		for src in COLL/Correct-mpi_allgather-001.c P2P/LocalConcurrency-mpi_irecv-001.c; do \
			echo "=== $$src"; \
			python3 -B scripts/bugbench/run_cover.py "$$bench/$$src" "$$work/run/$$src"; \
		done; \
	fi

coverlang-parser:
	@test -d "$(EXTERNAL_DIR)/$(COVERLANG_REPO)" || { \
		echo "CoVerLang missing. Clone with:"; \
		echo "git clone $(COVERLANG_URL) $(EXTERNAL_DIR)/$(COVERLANG_REPO) && git -C $(EXTERNAL_DIR)/$(COVERLANG_REPO) checkout $(COVERLANG_REV)"; \
		exit 1; }
	java -jar "$(EXTERNAL_DIR)/$(COVERLANG_REPO)/Externals/antlr-4.13.2-complete.jar" \
		-Dlanguage=Python3 -visitor -no-listener -Xexact-output-dir -o scripts/cover/coverlang \
		"$(EXTERNAL_DIR)/$(COVERLANG_REPO)/Grammars/ContractLexer.g4" \
		"$(EXTERNAL_DIR)/$(COVERLANG_REPO)/Grammars/ContractParser.g4"
	rm -f scripts/cover/coverlang/*.interp scripts/cover/coverlang/*.tokens