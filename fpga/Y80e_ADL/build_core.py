#!/usr/bin/env python3
"""Build Gowin's existing single-file input from Y80e's editable source fragments.

No HDL preprocessing: exact binary concatenation, original order.
Default checks only. Use --write explicitly after editing source fragments.
--expect-n5 is an additional baseline check for the N5s migration.
"""
from pathlib import Path
import argparse
import hashlib
import os
import re
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
SRC = ROOT / "core_src"
OUT = ROOT / "y80e_core.v"
FILES = (
    "version.v", "defines.v", "control.v", "datapath.v",
    "alu_log.v", "alu_math.v", "alu_shft.v", "aluamux.v", "alubmux.v",
    "aluout.v", "extint.v", "machine.v", "y80_top.v",
)
N5_SHA256 = "44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7"


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def gather():
    parts = []
    # Original Y80e hierarchy.v is the inclusion list (version.v is
    # loaded first by the original testbench). Read its order, but do
    # not feed hierarchy.v itself into the synthesis input.
    hierarchy = (SRC / "hierarchy.v").read_bytes()
    listed = tuple(x.decode("ascii") for x in re.findall(
        rb'^\s*`include\s+"([^"]+)"', hierarchy, re.MULTILINE))
    if ("version.v",) + listed != FILES:
        raise ValueError("hierarchy.v: unexpected include list/order")
    for name in ("version.v",) + listed:
        data = (SRC / name).read_bytes()
        if not data or not data.endswith(b"\n"):
            raise ValueError(f"{name}: empty or missing final newline")
        modules = re.findall(rb"^\s*module\s+(\w+)", data, re.MULTILINE)
        ends = re.findall(rb"^\s*endmodule\b", data, re.MULTILINE)
        if name in ("version.v", "defines.v"):
            if modules or ends:
                raise ValueError(f"{name}: module declaration in a definition header")
        elif modules != [name[:-2].encode()] or len(ends) != 1:
            raise ValueError(f"{name}: expected exactly one matching module and endmodule")
        parts.append(data)
    return b"".join(parts)


def atomic_write(data):
    # Same directory ensures atomic replacement and avoids incomplete HDL.
    fd, tmpname = tempfile.mkstemp(prefix=".y80e_core_", suffix=".tmp", dir=ROOT)
    try:
        with os.fdopen(fd, "wb") as f:
            f.write(data)
        os.replace(tmpname, OUT)
    finally:
        if os.path.exists(tmpname):
            os.unlink(tmpname)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    mode = ap.add_mutually_exclusive_group()
    mode.add_argument("--check", action="store_true", help="verify without writing (default)")
    mode.add_argument("--write", action="store_true", help="regenerate y80e_core.v")
    ap.add_argument("--expect-n5", action="store_true",
                    help="require the exact original N5 (LF) SHA-256")
    args = ap.parse_args()
    try:
        data = gather()
        digest = sha256(data)
        print(f"Combined: {len(FILES)} fragments, {len(data)} bytes")
        print(f"SHA256:   {digest}")
        if args.expect_n5 and digest != N5_SHA256:
            print(f"ERROR: differs from N5 baseline: {N5_SHA256}", file=sys.stderr)
            return 1
        existing = OUT.read_bytes() if OUT.exists() else None
        if existing == data:
            print("PASS: y80e_core.v matches fragments byte-for-byte; no write needed.")
            return 0
        if not args.write:
            print("ERROR: y80e_core.v is missing or stale. Review edits, then use --write.",
                  file=sys.stderr)
            if existing is not None:
                print(f"Existing: {sha256(existing)}", file=sys.stderr)
            return 1
        atomic_write(data)
        if OUT.read_bytes() != data:
            raise OSError("output verification failed")
        print("PASS: regenerated y80e_core.v; verified byte-for-byte.")
        return 0
    except (OSError, ValueError) as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main())
