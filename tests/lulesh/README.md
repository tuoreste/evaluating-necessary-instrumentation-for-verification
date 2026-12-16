# LULESH baseline

We use LULESH as an MPI application to establish a CoVer baseline before adding deliberate errors.

## Get the source

From the repository root on the host:

```bash
git clone https://github.com/LLNL/LULESH.git external/LULESH
git -C external/LULESH rev-parse HEAD
```

The `external/` directory is ignored by Git. The checkout is available at `/workspace/external/LULESH` inside `make shell`.

## Reproduce the baseline

On the host, from the project root:

```bash
make lulesh-source
git -C external/LULESH checkout --detach 3e01c40b3281aadb7f996525cdd4a3354f6d3801
make shell
```

Inside `make shell`:

```bash
make lulesh-baseline
make lulesh-timing
```

Both builds use MPI with OpenMP disabled. The default workload is 8 MPI
ranks at `-s 5`. Outputs and logs are under `/tmp/lulesh-build` inside
the container.

## Results

- Function callback sites: 283
- Memory-read callback sites: 2,396
- Memory-write callback sites: 722
- Total memory callback sites: 3,118
- Both builds completed 231 iterations.
- CoVer reported no runtime violation. The compile-time `static.log`
  contains `Double Request Use`, `Request Leak`, and local-write diagnostics.

| Build | Run 1 (s) | Run 2 (s) | Run 3 (s) |
| --- | ---: | ---: | ---: |
| Plain MPI | 0.51 | 0.53 | 0.53 |
| Full CoVer | 3.68 | 3.43 | 3.35 |

Times are wall-clock seconds and include MPI startup. Each run has its own
`.log` and `.time` file in the build directory.