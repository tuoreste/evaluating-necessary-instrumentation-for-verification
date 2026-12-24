# Why callbacks are needed

Start with the marked error sites CoVer reports at runtime under full instrumentation. For each callback, the driver tries removing it along with the removals already accepted. If a baseline site disappears, the driver keeps that callback and records `NEEDED`. The result describes that workload and removal order. [Driver](../../scripts/driver.py)

Memory callback IDs, lines, and static flags come from `driver_one_by_one.log` and the matching `full.ll`. The two original race tests also have the manual cross-check from `minimize.log` (#26). `W` means write, `R` means read, and `–` means the IR lacks a source line. A static flag of `1` means CoVer marked the site as relevant during compilation.

## Reason categories

| Category | What it is | Why it matters for these runs |
|---|---|---|
| **A. Other storage** | Access to storage outside the data buffer monitored by the race contract, such as `rank` or an MPI request slot | The access does not conflict with the monitored transfer. |
| **B. Buffer outside an active request** | Access before the matching request starts, after it completes, or on a rank that only uses blocking calls for that buffer | The corresponding non-blocking race rule is inactive at this access. |
| **C. Reported conflict during a request** | A forbidden access while CoVer considers the matching request active, reported in the full run | This callback supplies the conflicting access that the experiment needs to preserve. |
| **D. Conflict missed with full instrumentation** | A marked forbidden access that is outside the set reported at runtime, such as an offset into an active receive buffer in `one-buffer` | The removal experiment has no baseline report for this access to preserve. |
| **E. Permitted access during a request** | An access to an active buffer that the relevant contract allows, such as reading an `MPI_Isend` buffer | CoVer checks writes to the send buffer. The read supplies no conflict for that rule. |

Categories A–C also cover the helper and loop cases. A helper can access the same buffer address through a pointer, and a single callback instruction in a loop can report accesses on several iterations. Categories D and E separate two cases that also occur during active requests, with different reasons for the removal result.

## Read race (`irecv-read-before-wait.buggy.c`, 7 callbacks)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` (copy at function start) | 0 | no | A | not the buffer |
| 1 | W | – | `argv` (copy at function start) | 0 | no | A | not the buffer |
| 2 | W | 9 | `buf = 0` | 0 | no | B | before `MPI_Irecv` |
| 3 | R | 12 | `rank` in `if (rank == 0)` | 0 | no | A | not the buffer |
| 4 | W | 13 | `buf = 42` (rank 0) | 0 | no | B | rank 0 only uses blocking `MPI_Send` |
| 5 | R | 15 | `rank` in `else if (rank == 1)` | 0 | no | A | not the buffer |
| 6 | R | 18 | `buf` in `printf` (rank 1) | **1** | **yes** | C | read between `MPI_Irecv` (17) and `MPI_Wait` (19) |

## Write race (`isend-write-before-wait.buggy.c`, 8 callbacks)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` (copy at function start) | 0 | no | A | not the buffer |
| 1 | W | – | `argv` (copy at function start) | 0 | no | A | not the buffer |
| 2 | W | 9 | `buf = 0` | 0 | no | B | before `MPI_Isend` |
| 3 | R | 12 | `rank` in `if (rank == 0)` | 0 | no | A | not the buffer |
| 4 | W | 14 | `buf = 42` (rank 0) | 0 | no | B | before `MPI_Isend` (15) |
| 5 | W | 16 | `buf = 7` (rank 0) | **1** | **yes** | C | write between `MPI_Isend` (15) and `MPI_Wait` (17) |
| 6 | R | 18 | `rank` in `else if (rank == 1)` | 0 | no | A | not the buffer |
| 7 | R | 20 | `buf` in `printf` (rank 1) | 0 | no | B | after the blocking `MPI_Recv` (19); no request on rank 1 |

The callbacks on the `argc` and `argv` copies come from function setup. They have line `0` in the driver log and line `?` in `minimize.log`.

## Three buffers (`three-buffers.buggy.c`, 13 callbacks)

CoVer reports three marked conflicts. The final reads on line 30 share a source line but occur at different IR instructions, so their static flags are listed separately. [Driver log](../../results/three-buffers.buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` | 0 | no | A | Stores the argument count. |
| 1 | W | – | `argv` | 0 | no | A | Stores the argument vector. |
| 2 | W | 11 | `a` | 0 | no | B | Initializes `a` before the send. |
| 3 | W | 11 | `b` | 0 | no | B | Initializes `b` before the send. |
| 4 | W | 11 | `c` | 0 | no | B | Initializes `c` before the receive. |
| 5 | W | 11 | `d` | 0 | no | B | Initializes `d` before the receive. |
| 6 | R | 17 | `rank` | 0 | no | A | Selects the sender path. |
| 7 | W | 19 | `a` | 1 | **yes** | C | Writes to the send buffer after `MPI_Isend` on line 18 and before its wait on line 21. |
| 8 | R | 23 | `rank` | 0 | no | A | Selects the receiver path. |
| 9 | R | 25 | `c` | 1 | **yes** | C | Reads the receive buffer posted on line 24 before its wait on line 28. |
| 10 | W | 27 | `d` | 1 | **yes** | C | Writes to the receive buffer posted on line 26 before its wait on line 29. |
| 11 | R | 30 | `c` | 0 | no | B | Reads `c` after its wait on line 28. |
| 12 | R | 30 | `d` | 1 | no | B | Reads `d` after its wait on line 29, even though static analysis flagged the read. |

## One buffer (`one-buffer.buggy.c`, 11 callbacks)

One receive covers four integers. Full instrumentation reports line 23, the access at the buffer's start address. The accesses to `buf[1]` and `buf[2]` are also marked in the test. The result is consistent with CoVer matching the start address in this case. [Test evidence](../../tests/multi-error/README.md) · [Driver log](../../results/one-buffer.buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` | 0 | no | A | Stores the argument count. |
| 1 | W | – | `argv` | 0 | no | A | Stores the argument vector. |
| 2 | R | 18 | `rank` | 0 | no | A | Selects the sender path. |
| 3 | R | 21 | `rank` | 0 | no | A | Selects the receiver path. |
| 4 | R | 23 | `buf[0]` | 1 | **yes** | C | Reads the exact address passed to `MPI_Irecv` on line 22 before the wait on line 26. |
| 5 | W | 24 | `buf[1]` | 1 | no | D | Writes to an offset in the active receive buffer. Full instrumentation misses this marked site despite flag 1. |
| 6 | R | 25 | `buf[2]` | 0 | no | D | Reads another offset in the active buffer. Full instrumentation misses this marked site. |
| 7 | R | 27 | `buf[0]` | 0 | no | B | Reads element 0 after the wait on line 26. |
| 8 | R | 27 | `buf[1]` | 0 | no | B | Reads element 1 after the wait. |
| 9 | R | 27 | `buf[2]` | 0 | no | B | Reads element 2 after the wait. |
| 10 | R | 27 | `buf[3]` | 0 | no | B | Reads element 3 after the wait. |

## Loop (`loop.buggy.c`, 10 callbacks)

Each of the two conflicting instructions executes in three iterations. Removing its callback suppresses the event at that site on every iteration. The driver counts distinct source sites. [Driver log](../../results/loop.buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` | 0 | no | A | Stores the argument count. |
| 1 | W | – | `argv` | 0 | no | A | Stores the argument vector. |
| 2 | W | 12 | `x` | 0 | no | B | Initializes the send buffer before the loop. |
| 3 | W | 12 | `y` | 0 | no | B | Initializes the receive buffer before the loop. |
| 4 | R | 19 | `rank` | 0 | no | A | Selects the sender path each iteration. |
| 5 | W | 20 | `x` | 0 | no | B | Fills the send buffer before the current `MPI_Isend`. The previous send has completed. |
| 6 | W | 22 | `x` | 1 | **yes** | C | Writes to the send buffer after `MPI_Isend` on line 21 and before the wait on line 23 each iteration. |
| 7 | R | 24 | `rank` | 0 | no | A | Selects the receiver path each iteration. |
| 8 | R | 26 | `y` | 1 | **yes** | C | Reads the receive buffer after `MPI_Irecv` on line 25 and before the wait on line 27 each iteration. |
| 9 | R | 31 | `rank` | 0 | no | A | Selects which rank prints the sum. |

## Helper (`helper.buggy.c`, 9 callbacks)

`update(&a)` and `peek(&b)` pass the active buffer addresses to helpers. The needed memory callbacks sit in those helpers and both have flag 0. Full instrumentation finds the races and `filtered` mode misses them. [Harder tests](../../tests/harder/README.md) · [Driver log](../../results/helper.buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | 9 | `*value` (`a` in `update`) | 0 | **yes** | C | The write through `value` hits the send buffer from line 25 before its wait on line 27. |
| 1 | R | 13 | `*value` (`b` in `peek`) | 0 | **yes** | C | The read through `value` hits the receive buffer from line 29 before its wait on line 31. |
| 2 | W | – | `argc` | 0 | no | A | Stores the argument count. |
| 3 | W | – | `argv` | 0 | no | A | Stores the argument vector. |
| 4 | W | 18 | `a` | 0 | no | B | Initializes the send buffer before `MPI_Isend`. |
| 5 | W | 18 | `b` | 0 | no | B | Initializes the receive buffer before `MPI_Irecv`. |
| 6 | R | 24 | `rank` | 0 | no | A | Selects the sender path. |
| 7 | R | 28 | `rank` | 0 | no | A | Selects the receiver path. |
| 8 | R | 32 | `b` | 0 | no | B | Reads the received value after the wait on line 31. |

## Waitall and Test (`waitall-test.buggy.c`, 15 callbacks)

The send is completed by the `MPI_Test` polling loop. The receives are completed together by `MPI_Waitall`. Both completion patterns separate the conflicting accesses from the later reads. [Driver log](../../results/waitall-test.buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 0 | W | – | `argc` | 0 | no | A | Stores the argument count. |
| 1 | W | – | `argv` | 0 | no | A | Stores the argument vector. |
| 2 | W | 12 | `a` | 0 | no | B | Initializes the first receive buffer before its request. |
| 3 | W | 12 | `b` | 0 | no | B | Initializes the second receive buffer before its request. |
| 4 | W | 12 | `c` | 0 | no | B | Initializes the send buffer before its request. |
| 5 | W | 13 | `done` | 0 | no | A | Initializes the completion flag. |
| 6 | R | 19 | `rank` | 0 | no | A | Selects the sender path. |
| 7 | W | 20 | `other` | 0 | no | B | Initializes the buffer for the blocking `MPI_Send` on line 26. |
| 8 | W | 22 | `c` | 1 | **yes** | C | Writes to the send buffer after `MPI_Isend` on line 21 and before the `MPI_Test` loop completes it. |
| 9 | R | 23 | `done` | 0 | no | A | Reads the flag that controls polling. |
| 10 | R | 27 | `rank` | 0 | no | A | Selects the receiver path. |
| 11 | R | 30 | `a` | 1 | **yes** | C | Reads the receive buffer from line 28 before `MPI_Waitall` on line 32. |
| 12 | W | 31 | `b` | 1 | **yes** | C | Writes to the receive buffer from line 29 before `MPI_Waitall` on line 32. |
| 13 | R | 33 | `a` | 0 | no | B | Reads `a` after `MPI_Waitall`. |
| 14 | R | 33 | `b` | 1 | no | B | Reads `b` after `MPI_Waitall`, even though static analysis flagged the read. |

## LULESH (2 needed of 3,123 memory callbacks)

The patched run used 8 ranks, mesh size 5, and one iteration. Both needed accesses are shown below, alongside selected examples from the 3,121 removable callbacks. The same source line can contain several events. For example, line 425 reads and writes the same send-buffer address, but the send contract forbids the write. [Patch](../../tests/lulesh/errors.patch) · [Driver log](../../results/lulesh-buggy/driver_one_by_one.log)

| ID | Kind | Line | Variable | Static flag | Needed? | Category | Reason |
|---|---|---|---|---|---|---|---|
| 12 | W | 98 | `domain.recvRequest[i]` | 1 | no | A | Initializes a request handle slot to `MPI_REQUEST_NULL` before posting receives. The write targets request bookkeeping. |
| 17 | R | 113 | `domain.commDataRecv` pointer field | 0 | no | A | Loads the pointer used to find the buffer element. ID 18 reads the element itself. |
| 18 | R | 113 | `domain.commDataRecv[pmsg * maxPlaneComm]` | 1 | **yes** | C | Reads the first element of the receive region immediately after the matching `MPI_Irecv` on line 110, before completion. |
| 19 | W | 113 | `earlyRecv` | 0 | no | A | Stores the result of the early read in a separate local variable. |
| 134 | W | 399 | `domain.sendRequest[i]` | 1 | no | A | Initializes a send request handle slot to `MPI_REQUEST_NULL` before posting sends. The write targets request bookkeeping. |
| 140 | W | 415 | `destAddr[i]` | 0 | no | B | Packs data into the outgoing buffer before `MPI_Isend` on line 421. |
| 144 | R | 425 | `*pendingSend` | 0 | no | E | Reads the active send buffer. The `MPI_Isend` race rule permits that read. |
| 145 | W | 425 | `*pendingSend` | 0 | **yes** | C | Writes back through `pendingSend`, which aliases the `destAddr` passed to `MPI_Isend` on line 421. The pending send makes the store a conflict even when it writes the same value. |

## How to check a row
`minimize.log` shows the IR pointer of every callback. In both tests:

| Pointer | Variable |
|---|---|
| `%3` | `argc` |
| `%4` | `argv` |
| `%5` | `rank` |
| `%6` | `buf` (the MPI buffer) |

In `full.ll`, search for `PPDCV_Mem`. The following `load` or `store` shows the access that the callback reports. Follow its pointer to the debug declaration. In the read-race IR, `#dbg_declare(ptr %6, !137, …)` leads to `!137 = !DILocalVariable(name: "buf", …)`. For an array element, follow `getelementptr` back to the buffer and check its index. The callback's `!dbg` gives the source location.

## Static flags and callback removal

The static flag and the runtime removal decision agree on every memory callback in the read, write, and loop tests. For the two original races, the pass also confirmed that keeping only the needed callback preserves the race report and removing that callback alone loses it (#13).

For `summary.csv`, count a flagged but removable callback as a false positive for **callback selection** and a needed callback with flag 0 as a false negative. These terms compare the static flags with the observed baseline. For example, `one-buffer` ID 5 is a real marked conflict in the source and still counts as a false positive by this selection metric because full CoVer missed it.

| Test | Flagged but removable | Needed with flag 0 |
|---|---|---|
| `three-buffers` | ID 12 reads `d` after its wait. | — |
| `one-buffer` | ID 5 writes `buf[1]` during the receive, a marked site outside CoVer's full runtime results. | — |
| `helper` | — | IDs 0 and 1 access the active buffers through pointer arguments in `update` and `peek`. |
| `waitall-test` | ID 14 reads `b` after `MPI_Waitall`. | — |
| LULESH | IDs 12 and 134 initialize receive and send request handles, respectively. | ID 145 writes through `pendingSend` to the active send buffer. |

## Function callbacks (#46)

A function callback wraps a call and tells CoVer that it happened. Function removal restores the original direct call. The #46 runs varied eligible function callbacks while keeping memory instrumentation, so a memory access could still reach CoVer after the operation that starts its contract became invisible.

| Test | Needed of eligible | Function callback ID | Function and line | Reason category | Baseline report it preserves |
|---|---|---|---|---|---|
| [Read race](../../results/irecv-read-before-wait.buggy/driver_functions_one_by_one.log) | 1 of 7 | 4 | `MPI_Irecv`, 17 | Starts request | Opens the receive rule for the buffer read on line 18. |
| [Write race](../../results/isend-write-before-wait.buggy/driver_functions_one_by_one.log) | 1 of 7 | 3 | `MPI_Isend`, 15 | Starts request | Opens the send rule for the buffer write on line 16. |
| [Three buffers](../../results/three-buffers.buggy/driver_functions_one_by_one.log) | 3 of 9 | 3 | `MPI_Isend`, 18 | Starts request | Opens the send rule for `a`, written on line 19. |
| Three buffers | | 5 | `MPI_Irecv`, 24 | Starts request | Opens the receive rule for `c`, read on line 25. |
| Three buffers | | 6 | `MPI_Irecv`, 26 | Starts request | Opens the receive rule for `d`, written on line 27. |
| [One buffer](../../results/one-buffer.buggy/driver_functions_one_by_one.log) | 1 of 7 | 4 | `MPI_Irecv`, 22 | Starts request | Opens the receive rule for the reported read of `buf[0]` on line 23. |

`three-buffers` also flags the `MPI_Isend` of `b` on line 20 (function ID 4). That send buffer has no marked conflict. Removing its callback preserves the three baseline reports, even though its completion call can report that it did not see the request start.

**Completes request.** `MPI_Wait` stays wrapped so CoVer sees the completion event and can end the rule. The #46 runs excluded one `MPI_Wait` site in each simple race and in `one-buffer`, and four sites in `three-buffers`. Whitelisted sites have no eligible ID. The same reason applies to `MPI_Test` and `MPI_Waitall` in the contracts that use their completion tags. [Whitelist and contract tags](../notes/coverlang.md)

**Other runtime event.** Restoring a direct `MPI_Init` still initializes MPI. CoVer loses the `mpi_init` event, so later wrapped MPI calls can report `Missing Initialization call`. Likewise, a protected `MPI_Wait` can report `Unmatched Wait` when a restored direct send or receive leaves CoVer without the corresponding `request_gen` event.

The driver records references at new source locations separately. Its keep/remove decision checks whether every marked baseline location is still present, so a removal can preserve the original races and introduce additional diagnostics in the same trial. [Driver](../../scripts/driver.py)

## Rule for the report

A callback is needed in a removal trial if removing it makes CoVer lose a marked error that it reported with full instrumentation. Keep the completion callbacks that CoVer’s contracts use to close the monitoring interval so it can distinguish conflicting accesses from accesses after completion.
