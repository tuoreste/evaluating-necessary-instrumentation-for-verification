# Results

Each test has its own output folder. For example, `irecv-read-before-wait.buggy/`
contains results for `tests/data-race-read/irecv-read-before-wait.buggy.c`.

| File | Written by | Content |
|---|---|---|
| `full.ll`, `static.log` | `scripts/cover/cover_ir.sh` | Fully instrumented IR and CoVer's static analysis output |
| `driver_one_by_one.log`, `driver_functions_one_by_one.log` | `scripts/driver.py` | One-by-one decisions for memory and function callbacks |
| `random.csv`, `random_functions.csv` | `scripts/driver.py` | Seeded removal trials for memory and function callbacks |
| `minimal.ll`, `minimize.log`, `minimize_summary.csv` | `scripts/minimize.py` | The original manual minimization experiment and its separate summary |
| `summary.csv` | `scripts/summary.py` | One row per buggy test across the race, multi-error, harder, and LULESH cases |

## Reproduce the summary

Prepare the patched LULESH checkout before entering `make shell`. From the
container's project root, run the summary command. [LULESH setup](lulesh-buggy/README.md)

```bash
python3 -B scripts/summary.py
```

The script reads the saved one-by-one logs and builds and runs each buggy
test once with `filtered` instrumentation. It uses two MPI ranks for the C
tests and the original experiment settings for patched LULESH, which are
eight ranks, mesh size 5, and one iteration (`-s 5 -i 1`). The filtered builds
use temporary directories. Use `--out <path>` to write a preview elsewhere.

The original read and write memory logs record whether full instrumentation
found a violation. For their numeric full-run error counts, the script reads
the corresponding function logs. The MPI-BugBench comparison has its own
CSV. [MPI-BugBench summary](bugbench/summary.csv)

## Summary columns

| Column | Meaning |
|---|---|
| `test` | Result folder name |
| `errors_marked` | Distinct marked race sites in the source |
| `errors_found_full` | Marked sites reported at runtime with full instrumentation |
| `mem_callbacks_total` | Memory callbacks considered by the driver |
| `mem_needed` | Memory callbacks kept by the one-by-one experiment |
| `mem_flagged_static` | Memory callbacks with static flag 1 |
| `false_positives` | Flagged memory callbacks whose removal preserved the baseline reports |
| `false_negatives` | Memory callbacks kept by the driver with static flag 0 |
| `found_filtered` | Distinct marked sites reported at runtime with filtered instrumentation |
| `func_callbacks_removable` | Function callbacks eligible for removal under the whitelist used by the experiment |
| `func_needed` | Eligible function callbacks kept by the one-by-one experiment |

Blank function columns indicate that a function removal run was unavailable.
False positives and negatives here compare **callback selection** against the
saved full-instrumentation baseline.

## Summary of the buggy tests

| Test | Marked sites | Found full | Found filtered | Memory kept / total | Flagged | False positives | False negatives | Function kept / eligible |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `irecv-read-before-wait.buggy` | 1 | 1 | 1 | 1 / 7 | 1 | 0 | 0 | 1 / 7 |
| `isend-write-before-wait.buggy` | 1 | 1 | 1 | 1 / 8 | 1 | 0 | 0 | 1 / 7 |
| `three-buffers.buggy` | 3 | 3 | 3 | 3 / 13 | 4 | 1 | 0 | 3 / 9 |
| `one-buffer.buggy` | 3 | 1 | 1 | 1 / 11 | 2 | 1 | 0 | 1 / 7 |
| `loop.buggy` | 2 | 2 | 2 | 2 / 10 | 2 | 0 | 0 | — |
| `helper.buggy` | 2 | 2 | 0 | 2 / 9 | 0 | 0 | 2 | — |
| `waitall-test.buggy` | 3 | 3 | 3 | 3 / 15 | 4 | 1 | 0 | — |
| `lulesh-buggy` | 2 | 2 | 1 | 2 / 3,123 | 3 | 2 | 1 | — |

## Why the static flags differ

Each ID comes from the test's memory removal log. The source and IR analysis
gives the reasons below. [Callback analysis](../documents/evaluation/callbacks.md)

| Test | ID | Finding | Reason |
|---|---:|---|---|
| `three-buffers` | 12 | False positive | The flagged read of `d` happens after its matching `MPI_Wait`. |
| `one-buffer` | 5 | False positive | The write to `buf[1]` is a marked conflict that full CoVer misses at runtime, so the removal experiment has no report from that site to preserve. |
| `helper` | 0 | False negative | CoVer leaves the store through `value` in `update()` unflagged even though the pointer targets the active send buffer. |
| `helper` | 1 | False negative | CoVer leaves the load through `value` in `peek()` unflagged even though the pointer targets the active receive buffer. |
| `waitall-test` | 14 | False positive | The flagged read of `b` happens after `MPI_Waitall` completes its receive. |
| LULESH | 12 | False positive | The store initializes a receive request handle to `MPI_REQUEST_NULL`, outside the monitored data buffer. |
| LULESH | 134 | False positive | The store initializes a send request handle to `MPI_REQUEST_NULL`, outside the monitored data buffer. |
| LULESH | 145 | False negative | The unflagged store through `pendingSend` writes to the same buffer address that was passed to the active `MPI_Isend`. |
