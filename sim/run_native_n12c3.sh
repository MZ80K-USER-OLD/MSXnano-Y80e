#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$root/sim/check_native_n12c3.py"
python3 "$root/sim/check_adl34r_harness.py"
command -v iverilog >/dev/null && command -v vvp >/dev/null || { echo 'Icarus Verilog required for compiled RTL tests'; exit 1; }
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
core="$root/fpga/Y80e_ADL/y80e_core.v"
inc="$root/fpga/Y80e_ADL/core_src"
iverilog -g2012 -I "$inc" -s tb_n12c3_rst -o "$tmp/rst.vvp" "$core" "$root/sim/tb_n12c3_rst.v"
for i in {0..95}; do vvp "$tmp/rst.vvp" "+case=$i"; done
