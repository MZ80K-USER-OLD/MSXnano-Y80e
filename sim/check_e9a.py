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
# Undo only the targeted comment and two selector changes, then require
# the reconstructed e9 source to match precisely the hardware-tested version.
new_comment="""          // v050e9a: the SP step is always +/-1. Reuse the existing
          // stack address boundary detectors and precomputed bank values.
          // The lower 16-bit ALUMATH still writes data_bus as before.
          // Do not feed its late carry16 into SPL's upper-byte write mux:
          // synthesis can turn a conditional self-hold into a CE path."""
old_comment="""          // All pointer steps already use the lower 16-bit ALUMATH.
          // Its carry16 is no-borrow for ADD FFFFh, carry for ADD 0001h."""
old=s
for new,prev in [
    (new_comment,old_comment),
    ('spl_reg[23:16] <= spl_low_wrap_dec ?', 'spl_reg[23:16] <= !carry16 ?'),
    ('spl_reg[23:16] <= spl_low_wrap_inc ?', 'spl_reg[23:16] <= carry16 ?')
]:
    assert old.count(new)==1
    old=old.replace(new,prev)
assert sha256(old.encode()).hexdigest()=='bc89b720b8dacc8fa5e717e08e72bec7a2b932dd1a8deeeb48b117da1a8e5d26'
print('e9a: only the two SPL upper-byte selectors and comment changed; e9 source hash matches PASS')
print('e9a: local zero/all-ones comparators and original bank arithmetic reused PASS')
