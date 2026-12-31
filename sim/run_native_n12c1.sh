#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
python3 "$root/sim/check_native_n12c1.py"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_n12c1_rel -o "$tmp/rel.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_n12c1_rel.v"
for i in {0..109}; do vvp "$tmp/rel.vvp" "+case=$i"; done
