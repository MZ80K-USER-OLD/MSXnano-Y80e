#!/usr/bin/env bash
# Actual HDL comparison and full CPU regression, when Icarus is installed.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_aluout_n3c -o "$tmp/out.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/aluout_n3b_ref.v" "$root/sim/tb_aluout_n3c.v"
vvp "$tmp/out.vvp"
bash "$root/sim/run_native_n2.sh"
