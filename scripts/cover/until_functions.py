#!/usr/bin/env python3
"""Find the functions named in the "until" part of CoVer's contracts (#44).

A CoVer release contract says: after this call, an operation is forbidden UNTIL some
function is called, e.g. for MPI_Irecv:
    no! (read!(*0)) until! (call_tag!(req_complete,$:6))
The function in the until! part (here: every function tagged req_complete, like
MPI_Wait) must keep its instrumentation, otherwise CoVer can't see the end of the
forbidden period. These functions form the whitelist.

The contracts are parsed with CoVerLang's own grammar (ContractLexer.g4 /
ContractParser.g4), turned into a Python parser with ANTLR (see coverlang/README.md).

Input: an instrumented full.ll (contracts are kept as annotation strings) or CoVer's
contract header (/opt/cover/include/mpi_contracts.h).
"""

import argparse
import re
import sys
from collections import defaultdict
from pathlib import Path

from antlr4 import CommonTokenStream, InputStream
from antlr4.error.ErrorListener import ErrorListener

sys.path.insert(0, str(Path(__file__).resolve().with_name("coverlang")))
from ContractLexer import ContractLexer  # noqa: E402
from ContractParser import ContractParser  # noqa: E402


# ---------------------------------------------------------------- reading contracts

def contracts_from_ll(text):
    """(function, contract string) pairs from llvm.global.annotations in textual IR."""
    strings = {}
    for name, body in re.findall(r'^@([\w.$]+) = [^\n]*?c"((?:[^"\\]|\\.)*)"', text, re.MULTILINE):
        strings[name] = re.sub(r"\\([0-9A-Fa-f]{2})", lambda m: chr(int(m.group(1), 16)), body).rstrip("\0")
    annotations = re.search(r"^@llvm\.global\.annotations = .*$", text, re.MULTILINE)
    if annotations is None:
        return []
    pairs = []
    for function, string in re.findall(r"\{\s*ptr\s+@([\w.$]+),\s*ptr\s+@([\w.$]+)", annotations.group(0)):
        contract = strings.get(string, "")
        if contract.startswith("CONTRACT"):
            pairs.append((function, contract))
    return pairs


def contracts_from_header(text):
    """(function, contract string) pairs from declarations like `int MPI_Irecv(...) CONTRACT(...);`."""
    text = re.sub(r"^\s*#.*$", "", text, flags=re.MULTILINE)   # ignore #include / #define lines
    pairs = []
    previous_end = 0
    for match in re.finditer(r"CONTRACT(XFAIL|XSUCC)?\((.*?)\);", text, re.DOTALL):
        declaration = text[previous_end:match.start()]
        previous_end = match.end()
        declaration = re.sub(r"MACRO_SAFETY\((\w+)\)", r"\1", declaration)
        name = re.findall(r"(\w+)\s*\(", declaration)
        if not name:
            continue
        marker = "CONTRACT" + (match.group(1) or "")
        pairs.append((name[-1], marker + "{" + " ".join(match.group(2).split()) + "}"))
    return pairs


# ---------------------------------------------------------------- parsing (CoVerLang)

class RaiseOnError(ErrorListener):
    def syntaxError(self, recognizer, offendingSymbol, line, column, msg, e):
        raise ValueError(f"column {column}: {msg}")


def parse(contract):
    lexer = ContractLexer(InputStream(contract))
    lexer.removeErrorListeners()
    lexer.addErrorListener(RaiseOnError())
    parser = ContractParser(CommonTokenStream(lexer))
    parser.removeErrorListeners()
    parser.addErrorListener(RaiseOnError())
    return parser.start()


def walk(node):
    yield node
    for index in range(node.getChildCount()):
        child = node.getChild(index)
        if hasattr(child, "getChildCount"):
            yield from walk(child)


def message_of(node):
    """The MSG "..." of the closest enclosing formula (e.g. "Local Data Race - Local read")."""
    while node is not None:
        if isinstance(node, ContractParser.ExprFormulaContext) and node.msg is not None:
            return node.msg.text.strip('"')
        node = node.parentCtx
    return ""


def analyse(tree):
    """Return (until targets, tags of this function)."""
    until = []
    tags = set()
    for node in walk(tree):
        if isinstance(node, ContractParser.ReleaseOpContext):
            call = node.until
            kind = "call_tag" if call.OPCallTag() is not None else "call"
            until.append((kind, call.Variable().getText(), message_of(node)))
        elif isinstance(node, ContractParser.TagUnitContext):
            tags.add(node.Variable().getText())
    return until, tags


# ---------------------------------------------------------------- main

def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("source", type=Path, help="full.ll or mpi_contracts.h")
    parser.add_argument("-o", "--out", type=Path, default=Path("results/whitelist.txt"))
    parser.add_argument("--only-msg", default="", help='only contracts whose MSG contains this text, e.g. "Local Data Race"')
    args = parser.parse_args()

    text = args.source.read_text(errors="replace")
    pairs = contracts_from_ll(text) if args.source.suffix == ".ll" else contracts_from_header(text)
    if not pairs:
        sys.exit(f"No contracts found in {args.source}")

    tagged = defaultdict(set)          # tag -> functions carrying it
    reasons = defaultdict(set)         # whitelisted function -> why
    failed = 0
    for function, contract in pairs:
        try:
            until, tags = analyse(parse(contract))
        except ValueError as error:
            failed += 1
            print(f"Warning: can't parse the contract of {function}: {error}", file=sys.stderr)
            continue
        for tag in tags:
            tagged[tag].add(function)
        for kind, target, message in until:
            if args.only_msg and args.only_msg not in message:
                continue
            reasons[(kind, target)].add(f"{function}: {message}" if message else function)

    whitelist = defaultdict(set)       # function -> until targets that put it there
    for (kind, target), _ in reasons.items():
        functions = tagged.get(target, set()) if kind == "call_tag" else {target}
        for function in functions:
            whitelist[function].add(f"{kind}!({target})")

    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text("".join(f"{function}\n" for function in sorted(whitelist)))

    print(f"Contracts parsed: {len(pairs) - failed} of {len(pairs)}")
    print("until! targets:")
    for (kind, target), suppliers in sorted(reasons.items()):
        members = sorted(tagged.get(target, ())) if kind == "call_tag" else [target]
        print(f"  {kind}!({target}) -> {', '.join(members) or '(no function has this tag)'}"
              f"   [from {len(suppliers)} contracts]")
    print(f"Whitelist ({len(whitelist)} functions) written to {args.out}")


if __name__ == "__main__":
    main()