#!/usr/bin/env bash
# Usage: sim/run_wrapper.sh /path/to/MSXnano-repository
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
rtl="$1/fpga/Y80e_ADL"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -s tb_wrapper -o "$tmp/wrapper.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$rtl/y80e_msx_wrapper.v" "$rtl/adl_address_decoder.v" "$root/sim/tb_wrapper.v"
for name in ADL09 ADL09S; do
    vvp "$tmp/wrapper.vvp" "+com=$root/tests/$name.COM"
done
