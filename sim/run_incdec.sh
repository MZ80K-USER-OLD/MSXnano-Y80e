#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_incdec -o "$tmp/incdec.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_incdec.v"
vvp "$tmp/incdec.vvp" "+com=$root/sim/INCWIDTH.COM"
