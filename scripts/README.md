# scripts
Automation in Python and shell: building and running tests, minimization and the driver.
Run everything inside the container (`make shell`, in `/workspace`).

| Script | What it does |
|---|---|
| `cover/cover_ir.sh` | Instruments a test with CoVer and keeps the IR (`full.ll`, `static.log`, `full.exe`). See `cover/README.md`. |
| `cover/link_ir.sh` | Builds a program from a (possibly edited) `.ll` file. See `cover/README.md`. |
| `minimize.py` | Baseline (#10): removes the memory callbacks one by one and keeps only the ones needed to still detect the error. |
| `driver.py` | Uses the LLVM pass to remove memory callbacks one by one or in seeded random trials (#15, #16). |
| `bugbench/run_cover.py` | Runs MPI-BugBench cases with CoVer and compares the result with the expected one (#25). See `tests/mpi-bugbench/README.md`. |

## minimize.py

```bash
python3 scripts/minimize.py results/<test>/full.ll [--ranks 2]
```

For each `PPDCV_MemRCallback` / `PPDCV_MemWCallback` line, the script deletes it, rebuilds with `cover/link_ir.sh` and runs the program with `mpiexec`. If "Contract violation detected" is still printed (stdout or stderr), the callback stays removed; otherwise it is put back.

Writes `results/<test>/minimal.ll`, `results/<test>/minimize.log` and a row in `results/minimize_summary.csv` (see `results/README.md`). A test that reports no violation even with full instrumentation (a `.correct` version) only gets a row with `violation_with_full=False`.

## driver.py

Build the LLVM pass with `make pass` on the host. Then enter `make shell` and run this example from `/workspace`.

```bash
work=$(mktemp -d)
scripts/cover/cover_ir.sh \
  tests/data-race-read/irecv-read-before-wait.buggy.c "$work" full &&
python3 scripts/driver.py "$work/full.ll" &&
python3 scripts/driver.py "$work/full.ll" --mode random
```

- **One-by-one (default)** tries removing one more callback on each run. It accepts a removal only if CoVer still reports every marked error found with full instrumentation. It writes the decisions to `driver_one_by_one.log`.
- **Random** tries 20 seeds for each removal count, from zero to all memory callbacks. It prints the average number of baseline errors still found at each count and saves the individual trials in `random.csv`.
- **Function callbacks** (`--callbacks function`): the same two modes for CoVer's function callbacks. "Removing" one turns it back into a direct MPI call (see `pass/README.md`). Functions in the whitelist (`--whitelist`, default `results/whitelist.txt`, from #44) are never removed. Results go to `driver_functions_one_by_one.log` and `random_functions.csv`. Reports at lines that full instrumentation didn't report (e.g. `Unmatched Wait`) count as **new reports**: shown as `(new reports at …)` in the log and in the `new_reports` column.

Both outputs are saved beside the input `full.ll`.

### Test function callback removal

Run `make pass` on the host. Then enter `make shell` and run the following
from `/workspace`. Generating fresh IR inside the container gives it the
same target architecture as the MPI linker on both ARM64 and x86-64.

```bash
work=$(mktemp -d)
scripts/cover/cover_ir.sh \
  tests/data-race-read/irecv-read-before-wait.buggy.c "$work" full &&
python3 -B scripts/driver.py "$work/full.ll" --callbacks function
```

Expect `Result: 1 of 7 function callbacks needed.` The driver keeps the
`MPI_Irecv` callback at line 17 and writes the decisions to
`$work/driver_functions_one_by_one.log`.

