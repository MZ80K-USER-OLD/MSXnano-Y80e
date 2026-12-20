#!/usr/bin/env python3
"""Source-level verification; not HDL compilation or simulation."""
from pathlib import Path
from hashlib import sha256

root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
for token in [
    "wire [7:0] spl_inc_bank = spl_reg[23:16] + 8'd1;",
    "wire [7:0] spl_dec_bank = spl_reg[23:16] - 8'd1;",
    "wire spl_low_wrap_inc = &spl_reg[15:0];",
    "wire spl_low_wrap_dec = !(|spl_reg[15:0]);",
    "if (ld_sp) begin",
    "spl_reg[15:0] <= data_bus;",
    "if (aluop_reg == `ALUOP_ADD && alub_reg[`AB_SP]) begin",
    "if (alua_reg == `ALUA_M1)",
    "else if (alua_reg == `ALUA_ONE)",
    "spl_reg[23:16] <= spl_low_wrap_dec ? spl_dec_bank : spl_reg[23:16];",
    "spl_reg[23:16] <= spl_low_wrap_inc ? spl_inc_bank : spl_reg[23:16];",
    "end else sp_reg <= data_bus;"
]:
    assert token in s, token
for line in s.splitlines():
    if 'spl_reg[23:16] <=' in line:
        assert 'carry16' not in line, line
print('e9a local SPL comparators retained PASS')
