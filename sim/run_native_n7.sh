#!/usr/bin/env bash
# Optional simulation; does not generate or concatenate any RTL source.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
python3 "$root/sim/check_native_n7.py"
c++ -O2 -std=c++17 "$root/sim/check_native_n7.cpp" -o "$tmp/check_native_n7"
"$tmp/check_native_n7"
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -DNATIVE_N5_MONITOR -DNATIVE_N6_MONITOR -DNATIVE_N7_MONITOR -s tb_com -o "$tmp/core.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_com.v"
while IFS= read -r name || [ -n "$name" ]; do
  name="${name%$'\r'}"
  [ -z "$name" ] && continue
  echo "=== $name ==="
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done < "$root/tests/RUNNOW.BAT"
