# harder
Harder test programs for the removal experiments (#47). We stay on MPI-BugBench Level 1, because the higher levels don't change how we remove callbacks. Instead, each program here is a bit harder for CoVer than the simple races in `data-race-read/`, `data-race-write/` and `multi-error/`.

Each buggy access is marked `/* ERROR n */` in the code. Every program runs with **2 ranks**. Each has a correct twin `*.correct.c` with the same accesses moved after the MPI call that completes the request.

## loop.buggy.c: the races are inside a loop

| Error | Line | Access | Buffer | MPI call (line) | Rank |
|---|---|---|---|---|---|
| 1 | 22 | write `x = 100 + i` | `x` (send buffer) | `MPI_Isend` (21), `MPI_Wait` (23) | 0 |
| 2 | 26 | read `y` in `sum += y` | `y` (receive buffer) | `MPI_Irecv` (25), `MPI_Wait` (27) | 1 |

What's harder: every line runs 3 times, so CoVer sees each race 3 times at runtime. But there is still only **one** callback per source line, so the loop doesn't add callbacks.

## helper.buggy.c: the racing access is in another function

| Error | Line | Access | Buffer | MPI call (line) | Rank |
|---|---|---|---|---|---|
| 1 | 9 | write `*value = 42` in `update()` | `a` (send buffer), called at 26 | `MPI_Isend` (25), `MPI_Wait` (27) | 0 |
| 2 | 13 | read `*value` in `peek()` | `b` (receive buffer), called at 30 | `MPI_Irecv` (29), `MPI_Wait` (31) | 1 |

What's harder: the buffer is passed as a pointer, so the access isn't in the same function as the MPI calls. The callbacks of the racing accesses are in `update()` and `peek()`, not in `main()`.

## waitall-test.buggy.c: races on both ranks, completed by MPI_Test and MPI_Waitall

| Error | Line | Access | Buffer | MPI call (line) | Rank |
|---|---|---|---|---|---|
| 1 | 22 | write `c = 30` | `c` (send buffer) | `MPI_Isend` (21), `MPI_Test` loop (24) | 0 |
| 2 | 30 | read `a` in `printf` | `a` (receive buffer) | `MPI_Irecv` (28), `MPI_Waitall` (32) | 1 |
| 3 | 31 | write `b = 5` | `b` (receive buffer) | `MPI_Irecv` (29), `MPI_Waitall` (32) | 1 |

What's harder: the requests are not completed by `MPI_Wait`, but by `MPI_Test` in a loop and by one `MPI_Waitall` for two requests.

## Run with CoVer
Inside `make shell`:
```bash
for t in loop helper waitall-test; do
    for v in buggy correct; do
        scripts/cover/cover_ir.sh tests/harder/$t.$v.c results/$t.$v full > /dev/null
        echo "=== $t.$v"
        (cd results/$t.$v && mpiexec --allow-run-as-root -n 2 ./full.exe 2>&1 | grep -o "harder/$t.$v.c:[0-9]*" | sort -u)
    done
done
```
Expected: the buggy programs list every error line from the tables above (each report can also name the MPI call's line); the correct twins list nothing.

## Result with full instrumentation

| Program | Errors in the code | Found by CoVer | Reported lines |
|---|---|---|---|
| `loop.buggy` | 2 | <…> | <…> |
| `loop.correct` | 0 | <…> | <…> |
| `helper.buggy` | 2 | <…> | <…> |
| `helper.correct` | 0 | <…> | <…> |
| `waitall-test.buggy` | 3 | <…> | <…> |
| `waitall-test.correct` | 0 | <…> | <…> |

If CoVer misses an error even with full instrumentation, the test stays and the miss is written down here (like `one-buffer` in `multi-error/`).