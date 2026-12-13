# LULESH baseline

We use LULESH as an MPI application to establish a CoVer baseline before adding deliberate errors.

## Get the source

From the repository root on the host:

```bash
git clone https://github.com/LLNL/LULESH.git external/LULESH
git -C external/LULESH rev-parse HEAD
```

The `external/` directory is ignored by Git. The checkout is available at `/workspace/external/LULESH` inside `make shell`.