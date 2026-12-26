#!/usr/bin/env python3
"""N5s reversible packaging/integrity checks; no HDL or timing simulation."""
from pathlib import Path
import hashlib
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
CPU = ROOT / "fpga" / "Y80e_ADL"
BASE_SHA = "44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7"


def run(directory, *args, ok=True):
    result = subprocess.run(
        [sys.executable, str(directory / "build_core.py"), *args],
        cwd=directory.parent,
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    assert (result.returncode == 0) == ok, result.stdout
    return result.stdout


original = (CPU / "y80e_core.v").read_bytes()
assert len(original) == 396447
assert hashlib.sha256(original).hexdigest() == BASE_SHA
print(run(CPU, "--check", "--expect-n5"), end="")
assert len(list((ROOT / "tests").glob("*.COM"))) == 31
with tempfile.TemporaryDirectory() as t:
    temp = Path(t) / "path with spaces" / "Y80e_ADL"
    shutil.copytree(CPU, temp)
    out = temp / "y80e_core.v"
    out.unlink()
    run(temp, "--check", ok=False)
    assert not out.exists()
    print("PASS missing output: check fails without writing")
    run(temp, "--write", "--expect-n5")
    assert out.read_bytes() == original
    print("PASS regenerated output: all 396447 bytes match N5")
    part = temp / "core_src" / "alu_math.v"
    body = part.read_bytes()
    part.write_bytes(body + b"// test-only edit\n")
    run(temp, "--check", ok=False)
    run(temp, "--write", "--expect-n5", ok=False)
    assert out.read_bytes() == original
    print("PASS stale output and baseline mismatch rejected without overwriting")
    run(temp, "--write")
    assert out.read_bytes() != original
    run(temp, "--check")
    part.write_bytes(body.replace(b"module alu_math", b"module missing", 1))
    changed = out.read_bytes()
    run(temp, "--write", ok=False)
    assert out.read_bytes() == changed
    print("PASS invalid module fragment rejected without overwriting")
    part.write_bytes(body)
    run(temp, "--write", "--expect-n5")
    assert out.read_bytes() == original
    print("PASS edit/regenerate/restore baseline round trip")
print("PASS N5s packaging (31 unchanged COM files included; see separate comparison)")
