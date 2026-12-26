#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_control_n4b -o "$tmp/control.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/control_n4a_ref.v" "$root/sim/tb_control_n4b.v"
vvp "$tmp/control.vvp"
bash "$root/sim/run_native_n4a.sh"
