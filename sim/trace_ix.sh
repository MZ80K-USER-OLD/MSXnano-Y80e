#!/usr/bin/env bash
# Requires Icarus Verilog + vvp; reproduces ADL13B with optional index/RMW trace.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -s tb_com -o "$tmp/core.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$root/sim/tb_com.v"
vvp "$tmp/core.vvp" "+com=$root/tests/ADL13B.COM" +ixtrace
