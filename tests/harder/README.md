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

## Result with full instrumentation (17 Dec)

| Program | Errors in the code | Found by CoVer | Reported lines |
|---|---|---|---|
| `loop.buggy` | 2 | **2** | 22, 26 (+ MPI calls 21, 25) |
| `loop.correct` | 0 | 0 | – |
| `helper.buggy` | 2 | **2** | 9, 13 (+ MPI calls 25, 29) |
| `helper.correct` | 0 | 0 | – |
| `waitall-test.buggy` | 3 | **3** | 22, 30, 31 (+ MPI calls 21, 28, 29) |
| `waitall-test.correct` | 0 | 0 | – |

CoVer finds every error, and the correct twins have no false reports. `MPI_Test` and `MPI_Waitall` are handled like `MPI_Wait`.

## Removal experiments (driver, memory callbacks)

| Test | Memory callbacks | Needed | Needed callbacks (ID: line, function, static flag) |
|---|---|---|---|
| `loop.buggy` | 10 | 2 | 6: 22, `main`, 1 · 8: 26, `main`, 1 |
| `helper.buggy` | 9 | 2 | 0: 9, `update`, **0** · 1: 13, `peek`, **0** |
| `waitall-test.buggy` | 15 | 3 | 8: 22, `main`, 1 · 11: 30, `main`, 1 · 12: 31, `main`, 1 |

Logs: `results/<test>.buggy/driver_one_by_one.log`, random results: `results/<test>.buggy/random.csv` (20 seeds per count).

- **loop:** the loop doesn't change anything. One callback per racing line is needed, the same as without a loop.
- **waitall-test:** one needed callback per error, as in `three-buffers`.
- **helper:** the needed callbacks are in the helper functions, and both have **static flag 0**: CoVer's static analysis didn't mark them as risky, only the runtime check finds the races. With `filtered` instrumentation, these errors are missed (checked 17 Dec: `filtered` reports nothing for `helper.buggy`, but still finds the errors in `loop` and `waitall-test`).

If CoVer misses an error even with full instrumentation, the test stays and the miss is written down here (like `one-buffer` in `multi-error/`).

ARM64:

<!-- run all the 6programs -->
work=$(mktemp -d)

for test in loop helper waitall-test; do
  for variant in buggy correct; do
    name="$test.$variant"
    out="$work/$name"

    scripts/cover/cover_ir.sh "tests/harder/$name.c" "$out" full >/dev/null &&
    (cd "$out" && mpiexec --allow-run-as-root -n 2 ./full.exe) \
      >"$out/runtime.log" 2>&1 || break 2

    echo "=== $name"
    grep -E 'Contract violation detected|Reference:' "$out/runtime.log" | sort -u
  done
done

<!-- the callbacks driver -->
for test in loop helper waitall-test; do
  python3 -B scripts/driver.py "$work/$test.buggy/full.ll" || break
done
