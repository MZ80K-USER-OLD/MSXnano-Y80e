#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
for check in check_native_n7b1 check_native_n7c1 check_native_n10b_blockio check_native_n10b check_native_n11b; do
  python3 "$root/sim/$check.py"
done
command -v iverilog >/dev/null && command -v vvp >/dev/null || { echo 'Icarus Verilog required for the following RTL tests'; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
core="$root/fpga/Y80e_ADL/y80e_core.v"
inc="$root/fpga/Y80e_ADL/core_src"
iverilog -g2012 -I "$inc" -DNATIVE_N5_MONITOR -DNATIVE_N6_MONITOR -DNATIVE_N7B_MONITOR -DNATIVE_N7B1_MONITOR -DNATIVE_N7B2_MONITOR -DNATIVE_N7C_MONITOR -DNATIVE_N9_MONITOR -DNATIVE_N10A_MONITOR -DNATIVE_N10B_MONITOR -s tb_com -o "$tmp/core.vvp" "$core" "$root/sim/tb_com.v"
while IFS= read -r name || [[ -n "$name" ]]; do
  name="${name%$'\r'}"
  [[ -z "$name" ]] && continue
  echo "=== $name ==="
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done < "$root/tests/RUN11B.BAT"
for test in tb_restart_pc tb_native_irq tb_native_im2; do
  iverilog -g2012 -I "$inc" -s "$test" -o "$tmp/$test.vvp" "$core" "$root/sim/$test.v"
  for case in 0 1 2 3; do
    vvp "$tmp/$test.vvp" "+case=$case"
  done
done
