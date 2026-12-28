#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
for check in check_native_n7b1 check_native_n7c1 check_native_n10b_blockio check_native_n10b check_native_n11a; do
  if [[ -f "$root/sim/$check.py" ]]; then python3 "$root/sim/$check.py"; fi
done
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -DNATIVE_N5_MONITOR -DNATIVE_N6_MONITOR -DNATIVE_N7B_MONITOR -DNATIVE_N7B1_MONITOR -DNATIVE_N7B2_MONITOR -DNATIVE_N7C_MONITOR -DNATIVE_N9_MONITOR -DNATIVE_N10A_MONITOR -DNATIVE_N10B_MONITOR -s tb_com -o "$tmp/core.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_com.v"
while IFS= read -r name || [[ -n "$name" ]]; do
  name="${name%$'\r'}"
  [[ -z "$name" ]] && continue
  echo "=== $name ==="
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done < "$root/tests/RUNNOW.BAT"

iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_restart_pc -o "$tmp/restart.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_restart_pc.v"
for case in 0 1 2 3; do
  vvp "$tmp/restart.vvp" "+case=$case"
done
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_native_irq -o "$tmp/irq.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_native_irq.v"
for case in 0 1 2 3; do
  vvp "$tmp/irq.vvp" "+case=$case"
done
