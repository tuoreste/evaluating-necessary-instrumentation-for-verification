# LULESH callback removal

We ran patched LULESH with 8 MPI ranks, mesh size 5, and one iteration.
With full instrumentation, CoVer reported both marked errors at
`lulesh-comm.cc:113` and `lulesh-comm.cc:425`. The one-by-one driver kept
2 of 3,123 memory callbacks to preserve both findings.

`random_summary.csv` records 20 seeds each for removal counts 0–494,
plus nine counts spaced roughly 10 percentage points apart from 20%
to 100%. It covers 504 of the 3,124 possible removal counts.

## Reproduce the sampled curve

From the project root on the host, prepare a separate patched LULESH checkout:

```bash
make lulesh-source
git -C external/LULESH worktree add --detach \
  "$PWD/external/LULESH-buggy" 3e01c40b3281aadb7f996525cdd4a3354f6d3801
git -C external/LULESH-buggy apply "$PWD/tests/lulesh/errors.patch"
make pass
make shell
```

The commit ID pins LULESH to the exact version used in this experiment.
This gives `errors.patch` the source it was written for and lets contributors
reproduce the same error locations and callback counts.

Inside `make shell`, build the patched program and run the sampled experiment.

```bash
out=$(mktemp -d)
make lulesh-cover LULESH_REPO=LULESH-buggy LULESH_BUILD_DIR="$out"

python3 -B scripts/driver.py "$out/full.ll" \
  --mode random --ranks 8 --linker mpicxx --program-args="-s 5 -i 1" \
  --removed-counts 0 312 625 937 1249 1562 1874 2186 2498 2811 3123
```

This runs 20 seeds at each of 11 settings and writes `$out/random.csv`.
To reproduce every measured count in the committed summary, replace
`0 312` with `$(seq 0 494)` in the last command.