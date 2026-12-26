#!/usr/bin/env bash
# Usage: sim/run_wrapper.sh /path/to/MSXnano-repository
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
rtl="$1/fpga/Y80e_ADL"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
iverilog -g2012 -I "$root/fpga/Y80e_ADL/core_src" -s tb_wrapper -o "$tmp/wrapper.vvp" "$root/fpga/Y80e_ADL/y80e_core.v" "$rtl/y80e_msx_wrapper.v" "$rtl/adl_address_decoder.v" "$root/sim/tb_wrapper.v"
for name in ADL01 ADL02 ADL03 ADL04 ADL05 ADL06 ADL07 ADL08B ADL09 ADL09S ADL10 ADL11 ADL11A ADL12 ADL11F ADL18M ADL13 ADL13B ADL14 ADL15 ADL15X ADL16J ADL16R ADL16C ADL16F ADL21R ADL17 ADL17C ADL18 ADL18P ADL19; do
    vvp "$tmp/wrapper.vvp" "+com=$root/tests/$name.COM"
done
vvp "$tmp/wrapper.vvp" "+com=$root/sim/LD8WIDTH.COM"
