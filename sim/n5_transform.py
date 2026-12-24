#!/usr/bin/env python3
"""Exact reversible N4b -> N5 RTL substitutions; does not prove HDL semantics."""
import hashlib, sys
from pathlib import Path

BASE = '968491578490242c0faad14af0888078bd42a7a67c96842e835b53ee914dfeb9'
pairs = [
("""  reg   [23:0] pc_reg;                                     /* program counter              */""",
"""  reg   [23:0] pc_reg;                                     /* program counter              */
  // N5: one PC bank increment/decrement candidate, in parallel with
  // the low-word increment. Short PC increments use the same low word.
  wire [7:0] pc_inc_bank = pc_reg[23:16] + 8'd1;
  wire [7:0] pc_dec_bank = pc_reg[23:16] - 8'd1;
  wire [15:0] pc_inc_low = pc_reg[15:0] + 16'd1;
  wire pc_low_wrap_inc = &pc_reg[15:0];
  wire [7:0] pc_seq_bank = pc_low_wrap_inc ? pc_inc_bank : pc_reg[23:16];"""),
("""  wire [7:0] pc_rel_adjusted = pc_reg[23:16] +
                              (din0_reg[7] ? 8'hff : 8'h01);""",
"""  wire [7:0] pc_rel_adjusted = din0_reg[7] ? pc_dec_bank : pc_inc_bank;"""),
("""  wire [7:0] block_pc_bank = pc_reg[23:16] -
      {7'b0, ((alua_reg == `ALUA_M2) && !(|pc_reg[15:1]))};""",
"""  wire [7:0] block_pc_bank =
      ((alua_reg == `ALUA_M2) && !(|pc_reg[15:1])) ? pc_dec_bank : pc_reg[23:16];"""),
("""          pc_reg <= adl_mode ? pc_reg + 24'd1 : {mbase, pc_reg[15:0] + 16'd1};""",
"""          pc_reg <= {adl_mode ? pc_seq_bank : mbase, pc_inc_low};"""),
("""                     adl_mode ? (pc_reg[23:16] + {7'b0, (pc_inc_carry && state_reg != `sPCA)}) : mbase,""",
"""                     adl_mode ? ((pc_inc_carry && state_reg != `sPCA) ?
                                 pc_inc_bank : pc_reg[23:16]) : mbase,"""),
("""  wire [15:0] abs_rr_plus2 = rr_xfer_base_low + 16'd2;
  // EXTINT""",
"""  // EXTINT"""),
("""  wire [15:0] stack_plus2 = spl_reg[15:0] + 16'd2;""",
"""  // N5: both third-byte launch paths use a single +2 low-word adder.
  // Preserve abs_rr_loop priority, even if both selects are asserted.
  // Bank selection/boundary detection remains parallel and unchanged.
  wire [15:0] addr_plus2_base = abs_rr_loop ? rr_xfer_base_low : spl_reg[15:0];
  wire [15:0] addr_plus2 = addr_plus2_base + 16'd2;"""),
("""  assign addr_reg_in = abs_rr_loop ? {rr_xfer_bank, abs_rr_plus2} :
                       stack_plus2_addr ? {stack_addr_bank, stack_plus2} :""",
"""  assign addr_reg_in = abs_rr_loop ? {rr_xfer_bank, addr_plus2} :
                       stack_plus2_addr ? {stack_addr_bank, addr_plus2} :"""),
]
def check(s):
    assert hashlib.sha256(s.encode()).hexdigest() == BASE, 'N4b base SHA256 mismatch'
def transform(s, reverse=False):
    if not reverse: check(s)
    for old,new in ([(b,a) for a,b in pairs[::-1]] if reverse else pairs):
        assert s.count(old)==1, ('unexpected RTL occurrence count',old[:90],s.count(old))
        s=s.replace(old,new,1)
    if reverse: check(s)
    return s
if __name__=='__main__':
    mode,src,dst=sys.argv[1:]
    assert mode in ('forward','reverse')
    source=Path(src).read_bytes().decode('utf-8')
    result=transform(source, mode=='reverse')
    assert transform(result, mode!='reverse')==source
    Path(dst).write_bytes(result.encode('utf-8'))
    print('N5: 8 exact RTL substitutions; N4b SHA256 / round trip PASS')
