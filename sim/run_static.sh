#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
# N3c exact-source equivalence via port substitution, then replay
# historical checks on the reconstructed source, in a temporary tree.
# Only the legacy source-hash tests require a temporary flattened input.
# This temporary tree is removed by the EXIT trap. Gowin never calls this script.
mkdir -p "$tmp/n5_test/fpga/Y80e_ADL"
python3 "$root/sim/check_native_n5i.py" --test-source "$tmp/n5_test/fpga/Y80e_ADL/y80e_core.v"
cp -r "$root/sim" "$tmp/n5_test/sim"
cp -r "$root/tests" "$tmp/n5_test/tests"
candidate="$tmp/n5_test"
mkdir -p "$tmp/n4b_recovered/fpga/Y80e_ADL"
python3 "$candidate/sim/n5_transform.py" reverse "$candidate/fpga/Y80e_ADL/y80e_core.v" "$tmp/n4b_recovered/fpga/Y80e_ADL/y80e_core.v"
c++ -O2 -std=c++17 "$candidate/sim/check_native_n5.cpp" -o "$tmp/check_native_n5"
"$tmp/check_native_n5"
cp -r "$candidate/sim" "$tmp/n4b_recovered/sim"
cp -r "$candidate/tests" "$tmp/n4b_recovered/tests"
candidate="$tmp/n4b_recovered"
mkdir -p "$tmp/n4a_recovered/fpga/Y80e_ADL"
python3 "$candidate/sim/n4b_transform.py" reverse "$candidate/fpga/Y80e_ADL/y80e_core.v" "$tmp/n4a_recovered/fpga/Y80e_ADL/y80e_core.v"
cp -r "$candidate/sim" "$tmp/n4a_recovered/sim"
cp -r "$candidate/tests" "$tmp/n4a_recovered/tests"
candidate="$tmp/n4a_recovered"
mkdir -p "$tmp/n3d_recovered/fpga/Y80e_ADL"
python3 "$candidate/sim/check_native_n4a.py" "$tmp/n3d_recovered/fpga/Y80e_ADL/y80e_core.v"
cp -r "$candidate/sim" "$tmp/n3d_recovered/sim"
cp -r "$candidate/tests" "$tmp/n3d_recovered/tests"
candidate="$tmp/n3d_recovered"
mkdir -p "$tmp/n3c_recovered/fpga/Y80e_ADL"
python3 "$candidate/sim/check_native_n3d.py" "$tmp/n3c_recovered/fpga/Y80e_ADL/y80e_core.v"
cp -r "$candidate/sim" "$tmp/n3c_recovered/sim"
cp -r "$candidate/tests" "$tmp/n3c_recovered/tests"
candidate="$tmp/n3c_recovered"
mkdir -p "$tmp/recovered/fpga/Y80e_ADL"
python3 "$candidate/sim/check_native_n3c.py" "$tmp/recovered/fpga/Y80e_ADL/y80e_core.v"
cp -r "$candidate/sim" "$tmp/recovered/sim"
cp -r "$candidate/tests" "$tmp/recovered/tests"
root="$tmp/recovered"
python3 "$root/sim/check_decode.py"
python3 "$root/sim/check_e8.py"
python3 "$root/sim/check_e9.py"
python3 "$root/sim/check_e9a.py"
python3 "$root/sim/check_e10.py"
python3 "$root/sim/check_e11.py"
python3 "$root/sim/check_e12.py"
python3 "$root/sim/check_e12a.py"
python3 "$root/sim/check_e12b.py"
python3 "$root/sim/check_e12c.py"
python3 "$root/sim/check_e12d.py"
python3 "$root/sim/check_native_n1.py"
python3 "$root/sim/check_native_n2.py"
python3 "$root/sim/check_native_n3b.py"
c++ -O2 -std=c++17 "$root/sim/check_native_n2.cpp" -o "$tmp/check_native_n2"
"$tmp/check_native_n2"
c++ -O2 -std=c++17 "$root/sim/check_shared_arithmetic.cpp" -o "$tmp/check_shared_arithmetic"
"$tmp/check_shared_arithmetic"
c++ -O2 -std=c++17 "$root/sim/check_block_boundary.cpp" -o "$tmp/check_block_boundary"
"$tmp/check_block_boundary"
c++ -O2 -std=c++17 "$root/sim/check_carry.cpp" -o "$tmp/check_carry"
"$tmp/check_carry"
c++ -O2 -std=c++17 "$root/sim/check_spl_boundary.cpp" -o "$tmp/check_spl_boundary"
"$tmp/check_spl_boundary"
python3 - "$root" <<'PY'
from pathlib import Path
import sys
root=Path(sys.argv[1])
sys.path.insert(0,str(root/'sim'))
from reference_check import CPU
for file in (root/'tests/ADL11.COM',root/'sim/INCWIDTH.COM',*(root/'tests'/f'{n}.COM' for n in ('ADL09','ADL09S','ADL11A','ADL12','ADL11F','ADL18M','ADL13','ADL13B','ADL14','ADL15','ADL15X','ADL16J','ADL16R','ADL16C','ADL16F','ADL21R','ADL17','ADL17C','ADL18','ADL18P','ADL19'))):
    c=CPU(file.read_bytes())
    print(file.name,c.run(),'instructions',c.messages)
PY
