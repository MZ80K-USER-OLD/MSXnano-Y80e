#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$root/sim/check_native_n12.py"
# Run the previously staged regression and IM0 testbenches as well.
bash "$root/sim/run_native_n11e.sh"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
core="$root/fpga/Y80e_ADL/y80e_core.v"
inc="$root/fpga/Y80e_ADL/core_src"
iverilog -g2012 -I "$inc" -s tb_com -o "$tmp/core.vvp" "$core" "$root/sim/tb_com.v"
for name in ADL30J ADL30R; do
  vvp "$tmp/core.vvp" "+com=$root/tests/$name.COM"
done
iverilog -g2012 -I "$inc" -s tb_n12_jp -o "$tmp/jp.vvp" "$core" "$root/sim/tb_n12_jp.v"
for case in {0..75}; do vvp "$tmp/jp.vvp" "+case=$case"; done
