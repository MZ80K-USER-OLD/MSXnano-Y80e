#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$root/sim/check_native_n7b1.py"
python3 "$root/sim/check_native_n7c1.py"
python3 "$root/sim/check_native_n8a.py"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -DNATIVE_N5_MONITOR -DNATIVE_N6_MONITOR -DNATIVE_N7B_MONITOR -DNATIVE_N7B1_MONITOR -DNATIVE_N7B2_MONITOR -DNATIVE_N7C_MONITOR -DNATIVE_N8_MONITOR -s tb_com -o "$tmp/core.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_com.v"
while IFS= read -r name || [ -n "$name" ]; do
  name="${name%$'\r'}"
  [ -z "$name" ] && continue
  echo "=== $name ==="
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done < "$root/tests/RUNNOW.BAT"
