#!/usr/bin/env python3
"""Optional source-equivalence check. NOT a build or code generator.

Follow the actual nested include directives and hash the 13 design
fragments, preserving their bytes and order. Compare to N5.
--test-source permits a temporary flat input to the old hash-based
regression tests only; Gowin never needs or uses that temporary file.
"""
import argparse
import hashlib
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
CPU = ROOT / "fpga" / "Y80e_ADL"
INC = CPU / "core_src"
EXPECTED = [
    "version.v", "defines.v", "control.v", "datapath.v", "alu_log.v",
    "alu_math.v", "alu_shft.v", "aluamux.v", "alubmux.v", "aluout.v",
    "extint.v", "machine.v", "y80_top.v",
]
N5_SHA = "44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7"
DIRECTIVE = re.compile(rb'^\s*`include\s+"([^"\r\n]+)"(?:\s*/\*.*?\*/)?\s*$', re.MULTILINE)


def includes(path):
    content = path.read_bytes()
    names = [m.group(1).decode("ascii") for m in DIRECTIVE.finditer(content)]
    # In the two glue files, accept only comments, whitespace and include
    # directives. That prevents an accidental macro/RTL change in the glue.
    remaining = DIRECTIVE.sub(b"", content)
    remaining = re.sub(rb"/\*.*?\*/|//[^\r\n]*", b"", remaining, flags=re.S)
    if remaining.strip():
        raise ValueError(f"{path.name}: non-comment text outside literal include directives")
    return names


def check():
    entry = includes(CPU / "y80e_core.v")
    if entry != ["version.v", "hierarchy.v"]:
        raise ValueError(f"unexpected entry list: {entry}")
    hierarchy = includes(INC / entry[1])
    names = [entry[0]] + hierarchy
    if names != EXPECTED:
        raise ValueError(f"unexpected include order: {names}")
    # Prevent an accidental duplicate or a shadowing file in the entry folder.
    entries = {p.name for p in INC.glob("*.v")}
    if entries != set(names) | {"hierarchy.v"}:
        raise ValueError(f"unexpected RTL file set: {entries}")
    for n in set(names) | {"hierarchy.v"}:
        if (CPU / n).exists():
            raise ValueError(f"source name shadowed in entry directory: {n}")
    parts = [(INC / n).read_bytes() for n in names]
    for n, data in zip(names, parts):
        modules = re.findall(rb'^\s*module\s+(\w+)', data, re.M)
        ends = re.findall(rb'^\s*endmodule\b', data, re.M)
        if n in ["version.v", "defines.v"]:
            if modules or ends:
                raise ValueError(f"{n}: unexpected module")
        elif modules != [n[:-2].encode("ascii")] or len(ends) != 1:
            raise ValueError(f"{n}: module name/endmodule mismatch")
        if not data.endswith(b"\n") or re.search(rb'^\s*`include\b', data, re.M):
            raise ValueError(f"{n}: unexpected nested include or missing newline")
        print(f"{n:15} {data.count(bytes([10])):5} lines")
    data = b"".join(parts)
    digest = hashlib.sha256(data).hexdigest()
    print(f"Include order: {len(names)} fragments; {len(data)} bytes\nSHA256: {digest}")
    if digest != N5_SHA:
        raise ValueError(f"not the N5 baseline ({N5_SHA})")
    print("PASS: exact N5 design bytes and module order, excluding glue comments/directives")
    return data


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--test-source", type=Path, help="temporary file for historical source checks only")
    args = ap.parse_args()
    try:
        data = check()
        if args.test_source:
            path = args.test_source.resolve()
            if path.is_relative_to(ROOT):
                raise ValueError("temporary test source must be outside source tree")
            path.write_bytes(data)
        return 0
    except (OSError, ValueError) as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
