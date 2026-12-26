#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_alu_math_n2 -o "$tmp/alu.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/alu_math_n1_ref.v" "$root/sim/tb_alu_math_n2.v"
vvp "$tmp/alu.vvp"
bash "$root/sim/run.sh"
