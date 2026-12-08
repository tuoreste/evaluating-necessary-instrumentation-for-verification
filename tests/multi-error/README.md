# multi-error
Test programs with **several** local data races in one run (#36). With these we can see whether reduced instrumentation still finds all, some or none of the errors.

Each buggy access is marked `/* ERROR n */` in the code. Every program runs with **2 ranks**.

## three-buffers.buggy.c: three races on three different buffers

| Error | Line | Access | Buffer | MPI call (line) | Rank |
|---|---|---|---|---|---|
| 1 | 19 | write `a = 10` | `a` (send buffer) | `MPI_Isend` (18), `MPI_Wait` (21) | 0 |
| 2 | 25 | read `c` in `printf` | `c` (receive buffer) | `MPI_Irecv` (24), `MPI_Wait` (28) | 1 |
| 3 | 27 | write `d = 5` | `d` (receive buffer) | `MPI_Irecv` (26), `MPI_Wait` (29) | 1 |

Correct twin: `three-buffers.correct.c`, the same accesses after the `MPI_Wait` calls.

## one-buffer.buggy.c: three conflicting accesses to one buffer

| Error | Line | Access | Buffer | MPI call (line) | Rank |
|---|---|---|---|---|---|
| 1 | 23 | read `buf[0]` in `printf` | `buf` (receive buffer, 4 ints) | `MPI_Irecv` (22), `MPI_Wait` (26) | 1 |
| 2 | 24 | write `buf[1] = 7` | `buf` | `MPI_Irecv` (22), `MPI_Wait` (26) | 1 |
| 3 | 25 | read `buf[2]` (`sum = buf[2]`) | `buf` | `MPI_Irecv` (22), `MPI_Wait` (26) | 1 |

Correct twin: `one-buffer.correct.c`, the same accesses after `MPI_Wait`.

## Run with CoVer
Inside `make shell`:
```bash
for t in three-buffers one-buffer; do
    for v in buggy correct; do
        scripts/cover/cover_ir.sh tests/multi-error/$t.$v.c results/$t.$v full > /dev/null
        echo "=== $t.$v"
        mpiexec --allow-run-as-root -n 2 results/$t.$v/full.exe 2>&1 | grep -o "multi-error/$t.$v.c:[0-9]*" | sort -u
    done
done
```
Expected: the buggy programs list every error line from the tables above (each report can also name the MPI call's line); the correct twins list nothing.

## Result with full instrumentation (7 Dec)

| Program | Errors in the code | Found by CoVer | Reported lines |
|---|---|---|---|
| `three-buffers.buggy` | 3 | **3** | 19, 25, 27 (+ MPI calls 18, 24, 26) |
| `three-buffers.correct` | 0 | 0 | – |
| `one-buffer.buggy` | 3 | **1** (error 1 only) | 23 (+ `MPI_Irecv` 22) |
| `one-buffer.correct` | 0 | 0 | – |

**Why `one-buffer` finds only 1 of 3:** CoVer seems to check only the **start address** of the buffer passed to `MPI_Irecv` (`buf` = `buf[0]`). Accesses to other elements (`buf[1]`, `buf[2]`) are not reported. Check: a copy of the program without the `buf[0]` line reports **nothing at all**, so CoVer doesn't just stop after the first error, it never sees the other two.

So for the removal experiments (#37), the errors that can be lost are the ones CoVer finds with full instrumentation: 3 in `three-buffers`, 1 in `one-buffer`.