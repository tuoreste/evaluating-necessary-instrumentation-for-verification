"""Summarize callback-removal decisions from the saved driver logs."""

import argparse
import csv
import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from driver import ERROR_MARKER, detected

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
LULESH_SOURCE = ROOT / "external/LULESH-buggy/lulesh-comm.cc"
BASELINE = re.compile(r"^Errors found with full instrumentation: (\d+)$", re.MULTILINE)
RESULT = re.compile(r"^Result: (\d+) of (\d+) (?:memory|function) callbacks needed\.$", re.MULTILINE)
MEMORY_ROW = re.compile(
    r"^ID \d+ [RW] .+ source line \d+ static flag=([01]) -> (NEEDED|not needed)$",
    re.MULTILINE,
)


def count_filtered_errors(source, out, marked):
    """Build fresh filtered IR and count distinct marked runtime reports."""
    if source == LULESH_SOURCE:
        command = [
            "make", "lulesh-cover", "LULESH_REPO=LULESH-buggy",
            f"LULESH_BUILD_DIR={out}", "LULESH_INSTRUMENTATION=filtered",
        ]
        program = out / "lulesh-cover"
        run_options = {"ranks": 8, "program_args": ("-s", "5", "-i", "1")}
    else:
        command = [ROOT / "scripts/cover/cover_ir.sh", source, out, "filtered"]
        program = out / "full.exe"
        run_options = {}

    subprocess.run(command, cwd=ROOT, check=True, stdout=subprocess.DEVNULL)
    locations = {(file.resolve(), line) for file, line in detected(program, **run_options)}
    return len(marked & locations)


def summarize(folder, source, work):
    memory_log = folder / "driver_one_by_one.log"
    text = memory_log.read_text()
    function_log = folder / "driver_functions_one_by_one.log"
    function_text = function_log.read_text() if function_log.is_file() else None
    # The original memory logs recorded only whether a violation was found.
    baseline = BASELINE.search(text) or BASELINE.search(function_text or "")
    result = RESULT.search(text)
    callbacks = MEMORY_ROW.findall(text)
    if baseline is None or result is None:
        raise ValueError(f"Missing baseline or result in {memory_log}")

    needed, total = map(int, result.groups())
    if len(callbacks) != total or sum(status == "NEEDED" for _, status in callbacks) != needed:
        raise ValueError(f"Callback counts disagree in {memory_log}")

    function_needed = function_total = ""
    if function_text is not None:
        result = RESULT.search(function_text)
        if result is None:
            raise ValueError(f"Missing result in {function_log}")
        function_needed, function_total = map(int, result.groups())

    marked = {
        (source, number)
        for number, line in enumerate(source.read_text().splitlines(), start=1)
        if ERROR_MARKER.search(line)
    }
    if not marked:
        raise ValueError(f"No marked errors found in {source}")

    print(f"Running {folder.name} with filtered instrumentation", flush=True)
    found_filtered = count_filtered_errors(source, work / folder.name, marked)
    return {
        "test": folder.name,
        "errors_marked": len(marked),
        "errors_found_full": int(baseline.group(1)),
        "mem_callbacks_total": total,
        "mem_needed": needed,
        "mem_flagged_static": sum(flag == "1" for flag, _ in callbacks),
        "false_positives": sum(flag == "1" and status == "not needed" for flag, status in callbacks),
        "false_negatives": sum(flag == "0" and status == "NEEDED" for flag, status in callbacks),
        "found_filtered": found_filtered,
        "func_callbacks_removable": function_total,
        "func_needed": function_needed,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--out", type=Path, default=RESULTS / "summary.csv", help="Summary CSV path")
    args = parser.parse_args()
    if not LULESH_SOURCE.is_file():
        parser.error("Prepare the patched LULESH checkout using results/lulesh-buggy/README.md")

    sources = {path.stem: path for path in (ROOT / "tests").rglob("*.buggy.c")}
    sources["lulesh-buggy"] = LULESH_SOURCE
    for name in sorted(sources):
        log = RESULTS / name / "driver_one_by_one.log"
        if not log.is_file():
            parser.error(f"Missing driver log: {log}")

    with TemporaryDirectory(prefix="cover-summary-") as directory:
        work = Path(directory)
        rows = [summarize(RESULTS / name, source, work) for name, source in sorted(sources.items())]

    args.out.parent.mkdir(parents=True, exist_ok=True)
    with TemporaryDirectory(dir=args.out.parent, prefix=".summary-") as directory:
        pending = Path(directory) / "summary.csv"
        with pending.open("w", newline="") as stream:
            writer = csv.DictWriter(stream, fieldnames=list(rows[0]), lineterminator="\n")
            writer.writeheader()
            writer.writerows(rows)
        pending.replace(args.out)
    print(f"Wrote {len(rows)} results to {args.out}")


if __name__ == "__main__":
    main()
