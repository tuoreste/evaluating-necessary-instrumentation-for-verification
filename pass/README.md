# RemoveCallbacks LLVM pass

This LLVM pass works on CoVer callbacks in an instrumented `full.ll`.
`-callbacks=memory` is the default and selects memory reads and writes.
`-callbacks=function` selects calls wrapped by `PPDCV_FunctionCallback`.

- **List mode** (`-list-out`) writes eligible callback IDs to a CSV.
- **Remove mode** (`-remove-ids`) deletes selected memory callbacks or restores the original direct calls for selected function callbacks.
- **Random mode** (`-remove-fraction`, `-seed`) shuffles the eligible IDs and selects a fraction. `-removed-out` saves the selected IDs for replay.

## Build

make pass needs CoVerLang checked out at 57ed46f in external/CoVerLang and Ninja in the container.

Run from the host:

```bash
make pass
```

This builds the plugin inside the `cover-lab` container:

```text
pass/build/RemoveCallbacks.so
```

`pass/build/` is generated and is not committed.

## Run in list mode

Enter the container:

```bash
make shell
```

Then run:

```bash
opt \
  -load-pass-plugin=pass/build/RemoveCallbacks.so \
  -passes=removecallbacks \
  -list-out=/tmp/list.csv \
  -disable-output \
  results/<test>/full.ll
```

`-disable-output` prevents `opt` from writing another LLVM IR file. The callback list is written to the path passed through `-list-out`.

## Run in remove mode

Write the IDs to remove into a file (one per line), then let `opt` write the reduced IR with `-S -o`:

```bash
printf '0\n1\n2\n3\n4\n5\n' > /tmp/remove.txt

opt \
  -load-pass-plugin=pass/build/RemoveCallbacks.so \
  -passes=removecallbacks \
  -remove-ids=/tmp/remove.txt \
  -S results/irecv-read-before-wait.buggy/full.ll \
  -o /tmp/reduced.ll

scripts/cover/link_ir.sh /tmp/reduced.ll /tmp/reduced.exe
mpiexec --allow-run-as-root -n 2 /tmp/reduced.exe
```

- IDs that don't exist in this IR are skipped with a warning.
- Duplicate IDs and empty lines are ignored.
- A line that is not a number, or a file that can't be opened, stops `opt` with `LLVM ERROR` and exit code 1. The same happens if the `-list-out` file can't be written. This way a script calling the pass always notices a problem.
- `-list-out` and `-remove-ids` can be used together; the list always describes the IR *before* removal.
- The callbacks are only erased after all of them have been collected, because deleting an instruction while looping over its block breaks the loop.

### Check (issue #13)

The needed callback from the baseline (#10) is ID 6 for the read race and ID 5 for the write race.

| Test | IDs removed | Callbacks left | Race reported? |
|---|---|---|---|
| read race, keep only the needed one | 0–5 | 1 | yes |
| read race, remove only the needed one | 6 | 6 | no |
| write race, keep only the needed one | 0–4, 6, 7 | 1 | yes |
| write race, remove only the needed one | 5 | 7 | no |

## Callback list format

The list file is CSV with one row per memory callback:

```csv
id,kind,function,line,static_flag
6,R,main,18,1
```

Fields:

- `id`: zero-based callback ID in LLVM module order.
- `kind`: `R` for `PPDCV_MemRCallback` or `W` for `PPDCV_MemWCallback`.
- `function`: function containing the callback.
- `line`: original source line from LLVM debug information; `0` means unavailable.
- `static_flag`: first callback argument; `1` means CoVer's static analysis marked it relevant, otherwise `0`.

Callback IDs are valid only for the exact `full.ll` from which the list was generated. Regenerating or changing the IR may change the IDs.

## Run in random removal mode

After `make pass`, open `make shell` and run these commands from the project root.

```bash
test_dir=$(mktemp -d)
scripts/cover/cover_ir.sh \
  tests/data-race-read/irecv-read-before-wait.buggy.c "$test_dir/read" full

ir="$test_dir/read/full.ll"
plugin=pass/build/RemoveCallbacks.so

opt -load-pass-plugin="$plugin" -passes=removecallbacks \
  -remove-fraction=0.5 -seed=42 \
  -removed-out="$test_dir/removed.ids" \
  -S "$ir" -o "$test_dir/reduced.ll"
```

The seed controls the shuffle. The fraction controls how many callbacks are
removed. The count rounds down, so `0.5` removes 3 of the 7 memory callbacks in
this example. The default seed is `0`.

`-removed-out` writes one ID per line. To replay the same removal, pass that
file to `-remove-ids` using the exact same original `full.ll`.

```bash
opt -load-pass-plugin="$plugin" -passes=removecallbacks \
  -remove-ids="$test_dir/removed.ids" \
  -S "$ir" -o "$test_dir/replayed.ll" &&
cmp "$test_dir/reduced.ll" "$test_dir/replayed.ll"
```

### Check (issue #14)

- Running twice with seed `42` produced identical ID files and reduced IR.
- At fraction `0.5`, seed `42` selected IDs `0, 2, 4` and seed `99` selected
  `0, 2, 5` in this test.
- Fraction `0` removed zero callbacks and wrote an empty ID file. Fraction `1`
  removed all seven memory callbacks and wrote seven IDs.
- Replaying the saved IDs produced identical reduced IR. `cmp` printed nothing.

## Function callbacks and the whitelist

Use `-callbacks=function` to list or remove function callbacks.
In function mode, the pass derives the whitelist from the CoVer contracts in
the input IR. `-whitelist-msg="Local Data Race"` is the default message filter.
Pass `-whitelist-msg=""` to include every message. Use `-whitelist=<file>` to
override the generated whitelist and `-whitelist-out=<file>` to save the
effective list.

The function CSV has the columns `id,function,mpi_call,line,static_flag`.
`function` is the containing function, and `mpi_call` is the original target.
Protected callbacks and unsupported call forms stay wrapped and receive no ID.
Use the same `full.ll`, callback mode, and whitelist when replaying IDs.

After `make pass` on the host, run the following inside `make shell`.
Generate the IR inside the container so it matches the architecture used for linking.

```bash
demo=$(mktemp -d)
scripts/cover/cover_ir.sh \
  tests/data-race-read/irecv-read-before-wait.buggy.c "$demo" full

opts=(-load-pass-plugin=pass/build/RemoveCallbacks.so -passes=removecallbacks
      -verify-each -callbacks=function)
ir="$demo/full.ll"

opt "${opts[@]}" -list-out="$demo/functions.csv" -disable-output "$ir"
cat "$demo/functions.csv"

awk -F, '$3 == "MPI_Irecv" {print $1}' "$demo/functions.csv" > "$demo/remove.ids"
opt "${opts[@]}" -remove-ids="$demo/remove.ids" -S "$ir" -o "$demo/reduced.ll"
scripts/cover/link_ir.sh "$demo/reduced.ll" "$demo/reduced.exe"
(cd "$demo" && mpiexec --allow-run-as-root -n 2 ./reduced.exe)
```

The list has seven eligible callbacks and excludes `MPI_Wait`. The program
still calls `MPI_Irecv` directly and completes. CoVer can report `Unmatched Wait`
because it still sees the wait but no longer sees the event that created the request.

To verify random removal and replay, run:

```bash
opt "${opts[@]}" -remove-fraction=1 -seed=42 \
  -removed-out="$demo/random.ids" -S "$ir" -o "$demo/random.ll"
opt "${opts[@]}" -remove-ids="$demo/random.ids" \
  -S "$ir" -o "$demo/replayed.ll"
cmp "$demo/random.ll" "$demo/replayed.ll"
grep -E 'call .*@PPDCV_FunctionCallback.*ptr @MPI_Wait,' "$demo/random.ll"
```

`cmp` should print nothing. The last command should show the protected
`MPI_Wait` callback still wrapping the call.