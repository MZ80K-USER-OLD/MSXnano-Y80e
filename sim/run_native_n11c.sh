#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
for check in check_native_n7b1 check_native_n7c1 check_native_n10b_blockio check_native_n10b check_native_n11b2 check_native_n11b3 check_parallel_decode check_native_n11c; do
  python3 "$root/sim/$check.py"
done
command -v iverilog >/dev/null && command -v vvp >/dev/null || { echo 'Icarus Verilog required for the following RTL tests'; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
core="$root/fpga/Y80e_ADL/y80e_core.v"
inc="$root/fpga/Y80e_ADL/core_src"
iverilog -g2012 -I "$inc" -s tb_com -o "$tmp/core.vvp" "$core" "$root/sim/tb_com.v"
while IFS= read -r name || [[ -n "$name" ]]; do
  name="${name%$'\r'}"
  [[ -z "$name" ]] && continue
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done < "$root/tests/RUN11C.BAT"
for test in tb_restart_pc tb_native_irq tb_native_im2 tb_madl_irq; do
  iverilog -g2012 -I "$inc" -s "$test" -o "$tmp/$test.vvp" "$core" "$root/sim/$test.v"
  cases='0 1 2 3'
  [[ "$test" != tb_madl_irq ]] || cases='0 1 2 3 4 5'
  for case in $cases; do vvp "$tmp/$test.vvp" "+case=$case"; done
done
