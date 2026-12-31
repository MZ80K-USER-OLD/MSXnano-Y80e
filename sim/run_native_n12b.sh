#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$root/sim/check_native_n12b.py"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
core="$root/fpga/Y80e_ADL/y80e_core.v"
inc="$root/fpga/Y80e_ADL/core_src"
iverilog -g2012 -I "$inc" -s tb_n12b_wait -o "$tmp/wait.vvp" "$core" "$root/sim/tb_n12b_wait.v"
vvp "$tmp/wait.vvp"
iverilog -g2012 -I "$inc" -s tb_n12b_prefix -o "$tmp/prefix.vvp" "$core" "$root/sim/tb_n12b_prefix.v"
for i in {0..23}; do vvp "$tmp/prefix.vvp" "+case=$i"; done
