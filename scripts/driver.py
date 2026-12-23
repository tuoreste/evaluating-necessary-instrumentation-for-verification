"""Minimize CoVer callbacks (memory or function) using the RemoveCallbacks pass."""

import argparse
import csv
import os
import subprocess
import re
import math
import shlex
from contextlib import contextmanager
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
PLUGIN = ROOT / "pass/build/RemoveCallbacks.so"
LINK_IR = ROOT / "scripts/cover/link_ir.sh"
VIOLATION = "Contract violation detected"
REFERENCE = re.compile(
    r"Reference:[ \t]+([^\r\n]+?):(\d+)(?::\d+)?(?=\s|$)"
)
ERROR_MARKER = re.compile(r"/\*\s*ERROR\s+\d+\s*\*/|//\s*BUG:")

OPT = ["opt", f"-load-pass-plugin={PLUGIN}", "-passes=removecallbacks"]

# Which callbacks the pass works on. Set in main(): memory (default) or function + whitelist.
CALLBACKS = "memory"
SELECT = []


def list_callbacks(full_ll):
    """Read the pass's callback list in module order."""
    with TemporaryDirectory(prefix="cover-list-") as directory:
        list_file = Path(directory) / "callbacks.csv"
        subprocess.run(
            [*OPT, *SELECT, f"-list-out={list_file}", "-disable-output", full_ll],
            check=True,
        )
        with list_file.open(newline="") as stream:
            return list(csv.DictReader(stream))

@contextmanager
def build(full_ll, remove_ids=(), *, fraction=None, seed=0, removed_out=None, linker="mpicc"):
    """Build a trial by callback ID or by seeded fraction."""
    with TemporaryDirectory(prefix="cover-trial-") as directory:
        workdir = Path(directory)
        reduced_ll = workdir / "trial.ll"
        program = workdir / "trial.exe"

        if fraction is None:
            remove_file = workdir / "remove.ids"
            remove_file.write_text("".join(f"{id_}\n" for id_ in sorted(remove_ids)))
            options = [f"-remove-ids={remove_file}"]
        else:
            options = [f"-remove-fraction={fraction}", f"-seed={seed}"]
            if removed_out is not None:
                options.append(f"-removed-out={removed_out}")

        subprocess.run(
            [*OPT, *SELECT, *options, "-S", full_ll, "-o", reduced_ll],
            check=True,
        )
        subprocess.run(
            [LINK_IR, reduced_ll, program, "--linker", linker],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        yield program


def detected(program, *, ranks=2, program_args=()):
    """Run MPI and return the source locations reported by CoVer."""
    command = ["mpiexec", "--oversubscribe", "-n", str(ranks), program, *program_args]
    if os.geteuid() == 0:
        command.insert(1, "--allow-run-as-root")

    run = subprocess.run(
        command,
        cwd=program.parent,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        timeout=120,
    )
    if VIOLATION in run.stdout:
        return {
            (Path(file), int(line))
            for file, line in REFERENCE.findall(run.stdout)
        }

    if run.returncode != 0:
        raise RuntimeError(f"MPI exited with status {run.returncode}\n{run.stdout}")

    return set()

def baseline_errors(full_ll, *, linker="mpicc", **run_options):
    """Return (marked error locations, all reported locations) with full instrumentation."""
    with build(full_ll, linker=linker) as program:
        locations = detected(program, **run_options)

    source_lines = {
        file: file.read_text(errors="replace").splitlines()
        for file in {file for file, _ in locations}
        if file.is_file()
    }
    errors = set()
    for file, line in locations:
        lines = source_lines.get(file, ())
        if 1 <= line <= len(lines) and ERROR_MARKER.search(lines[line - 1]):
            errors.add((file, line))
    return errors, locations


def describe(locations):
    return ", ".join(f"{file.name}:{line}" for file, line in sorted(locations)) or "-"


def one_by_one(full_ll, *, linker="mpicc", **run_options):
    """Keep each removal that preserves every baseline error."""
    callbacks = list_callbacks(full_ll)
    suffix = "" if CALLBACKS == "memory" else "_functions"
    log_file = full_ll.with_name(f"driver{suffix}_one_by_one.log")
    removed = set()
    baseline, baseline_locations = baseline_errors(full_ll, linker=linker, **run_options)

    entries = [
        f"Errors found with full instrumentation: {len(baseline)}",
        f"Baseline error sites: {describe(baseline)}",
    ]
    if CALLBACKS == "function":
        entries.insert(0, "Callbacks: function (whitelisted functions are never removed)")

    if baseline:
        for callback in callbacks:
            callback_id = int(callback["id"])
            trial_removed = removed | {callback_id}

            with build(full_ll, trial_removed, linker=linker) as program:
                found = detected(program, **run_options)
            missing = baseline - found
            new_reports = found - baseline_locations

            if not missing:
                removed.add(callback_id)

            decision = "NEEDED" if missing else "not needed"
            if new_reports:
                decision += f" (new reports at {describe(new_reports)})"
            label = callback["kind"] if CALLBACKS == "memory" else callback["mpi_call"]
            entries.append(
                f"ID {callback_id} {label} {callback['function']} "
                f"source line {callback['line']} static flag={callback['static_flag']} "
                f"-> {decision}"
            )

        needed = len(callbacks) - len(removed)
        entries.append(f"Result: {needed} of {len(callbacks)} {CALLBACKS} callbacks needed.")
    else:
        entries.append("The baseline reported no marked errors. No removals were tested.")

    report = "\n".join(entries)
    log_file.write_text(report + "\n")
    print(report)

def random_experiment(full_ll, *, linker="mpicc", removed_counts=None, **run_options):
    """Measure how many baseline errors survive each removal count."""
    function_mode = CALLBACKS == "function"
    csv_path = full_ll.with_name("random_functions.csv" if function_mode else "random.csv")
    total_callbacks = len(list_callbacks(full_ll))
    if removed_counts is None:
        removed_counts = range(total_callbacks + 1)
    else:
        removed_counts = sorted(set(removed_counts))
        if any(count < 0 or count > total_callbacks for count in removed_counts):
            raise SystemExit(f"Removal counts must be between 0 and {total_callbacks}.")
    baseline, baseline_locations = baseline_errors(full_ll, linker=linker, **run_options)
    errors_total = len(baseline)
    seeds = range(20)

    print(f"Callbacks: {CALLBACKS} ({total_callbacks} removable)")
    print(f"Errors found with full instrumentation: {errors_total}")
    print("Removed callbacks | Average errors found" + (" | Average new reports" if function_mode else ""))

    with TemporaryDirectory(prefix="cover-random-", dir=full_ll.parent) as directory:
        workdir = Path(directory)
        removed_out = workdir / "removed.ids"
        pending_csv = workdir / "random.csv"

        with pending_csv.open("w", newline="") as stream:
            writer = csv.writer(stream, lineterminator="\n")
            columns = ["removed_count", "seed", "removed_ids", "errors_found", "errors_total"]
            writer.writerow(columns + (["new_reports"] if function_mode else []))

            for removed_count in removed_counts:
                fraction = removed_count / total_callbacks if total_callbacks else 0.0
                if int(fraction * total_callbacks) < removed_count:
                    fraction = math.nextafter(fraction, 1.0)

                found_sum = 0
                new_sum = 0
                for seed in seeds:
                    with build(
                        full_ll, fraction=fraction, seed=seed, removed_out=removed_out, linker=linker
                    ) as program:
                        ids = removed_out.read_text().split()
                        if len(ids) != removed_count or len(set(ids)) != removed_count:
                            raise RuntimeError(
                                f"Expected {removed_count} unique removed IDs for seed {seed}, "
                                f"got {ids}"
                            )

                        found = detected(program, **run_options)
                        errors_found = len(baseline & found)
                        new_reports = len(found - baseline_locations)

                    row = [removed_count, seed, " ".join(ids), errors_found, errors_total]
                    writer.writerow(row + ([new_reports] if function_mode else []))
                    found_sum += errors_found
                    new_sum += new_reports

                average = found_sum / len(seeds)
                line = f"{removed_count:17} | {average:20.2f}"
                if function_mode:
                    line += f" | {new_sum / len(seeds):19.2f}"
                print(line, flush=True)

        pending_csv.replace(csv_path)

    print(f"Wrote {csv_path}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("full_ll", type=Path, help="CoVer-instrumented LLVM IR")
    parser.add_argument("--mode", choices=("one-by-one", "random"), default="one-by-one")
    parser.add_argument("--callbacks", choices=("memory", "function"), default="memory",
                        help="which callbacks to remove (default: memory)")
    parser.add_argument("--whitelist", type=Path,
                        help="override the whitelist derived from IR in function mode")
    parser.add_argument("--ranks", type=int, default=2)
    parser.add_argument("--program-args", default="")
    parser.add_argument("--linker", choices=("mpicc", "mpicxx"), default="mpicc")
    parser.add_argument(
        "--removed-counts",
        type=int,
        nargs="+",
        help="Test these callback removal counts in random mode",
    )
    args = parser.parse_args()
    if args.removed_counts is not None and args.mode != "random":
        parser.error("--removed-counts requires --mode random")

    if args.ranks < 1:
        parser.error("--ranks must be positive")
    try:
        program_args = shlex.split(args.program_args)
    except ValueError as error:
        parser.error(f"Invalid --program-args: {error}")

    CALLBACKS = args.callbacks
    if CALLBACKS == "function":
        SELECT = ["-callbacks=function"]
        if args.whitelist is not None:
            if not args.whitelist.is_file():
                parser.error(f"Whitelist not found: {args.whitelist}")
            SELECT.append(f"-whitelist={args.whitelist.resolve()}")
    full_ll = args.full_ll.resolve()
    options = {
        "ranks": args.ranks,
        "program_args": program_args,
        "linker": args.linker,
    }
    if args.mode == "random":
        random_experiment(full_ll, removed_counts=args.removed_counts, **options)
    else:
        one_by_one(full_ll, **options)