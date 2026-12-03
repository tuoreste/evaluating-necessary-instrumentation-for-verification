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