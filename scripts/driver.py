"""Minimize CoVer memory callbacks using the RemoveCallbacks pass."""

import argparse
import csv
import os
import subprocess
from contextlib import contextmanager
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[1]
PLUGIN = ROOT / "pass/build/RemoveCallbacks.so"
LINK_IR = ROOT / "scripts/cover/link_ir.sh"
VIOLATION = "Contract violation detected"

OPT = ["opt", f"-load-pass-plugin={PLUGIN}", "-passes=removecallbacks"]


def list_callbacks(full_ll):
    """Read the pass's callback list in module order."""
    with TemporaryDirectory(prefix="cover-list-") as directory:
        list_file = Path(directory) / "callbacks.csv"
        subprocess.run(
            [*OPT, f"-list-out={list_file}", "-disable-output", full_ll],
            check=True,
        )
        with list_file.open(newline="") as stream:
            return list(csv.DictReader(stream))

@contextmanager
def build(full_ll, remove_ids):
    """Build one trial and keep its executable available while it runs."""
    with TemporaryDirectory(prefix="cover-trial-") as directory:
        workdir = Path(directory)
        remove_file = workdir / "remove.ids"
        reduced_ll = workdir / "trial.ll"
        program = workdir / "trial.exe"

        remove_file.write_text("".join(f"{id_}\n" for id_ in sorted(remove_ids)))
        subprocess.run(
            [*OPT, f"-remove-ids={remove_file}", "-S", full_ll, "-o", reduced_ll],
            check=True,
        )
        subprocess.run(
            [LINK_IR, reduced_ll, program],
            check=True,
            stdout=subprocess.DEVNULL,
        )
        yield program


def detected(program):
    """Run two MPI ranks and check their combined output for a violation."""
    command = ["mpiexec", "--oversubscribe", "-n", "2", program]
    if os.geteuid() == 0:
        command.insert(1, "--allow-run-as-root")

    run = subprocess.run(
        command,
        cwd=program.parent,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        timeout=120,
    )
    if VIOLATION in run.stdout:
        return True
    if run.returncode != 0:
        raise RuntimeError(f"MPI exited with status {run.returncode}\n{run.stdout}")
    return False