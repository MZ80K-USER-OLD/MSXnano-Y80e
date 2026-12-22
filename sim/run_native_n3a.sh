#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -s tb_native_n3a -o "$tmp/bus.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/aluout_n2_ref.v" "$root/sim/tb_native_n3a.v"
vvp "$tmp/bus.vvp"
bash "$root/sim/run_native_n2.sh"
