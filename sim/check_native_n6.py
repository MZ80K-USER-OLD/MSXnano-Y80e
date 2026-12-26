#!/usr/bin/env python3
"""N6 structural and arithmetic proof for binary-valued signals.
Not a Verilog simulator or a post-route timing proof.
"""
from pathlib import Path
import hashlib, re
root = Path(__file__).resolve().parents[1]
cpu = root / 'fpga/Y80e_ADL'
inc = cpu / 'core_src'
old = b"""  wire pc_inc_carry = carry16 && (alua_reg == `ALUA_ONE) &&
                      (alub_reg == `ALUB_PC) && (aluop_reg == `ALUOP_ADD);
"""
decl = b"""  reg [`ALUOP_IDX:0] aluop_reg   /* synthesis syn_preserve=1 */;
"""
new = b"""  // N6: for the exact registered ALU operation A=1, B=PC, ADD,
  // carry16 is equivalent to PC[15:0]==FFFF. Share the existing
  // sequential PC boundary detector; bypass AMUX/BMUX/ALUMATH on the
  // PC upper-byte update path, without changing the original guards.
  wire pc_inc_carry = pc_low_wrap_inc && (alua_reg == `ALUA_ONE) &&
                      (alub_reg == `ALUB_PC) && (aluop_reg == `ALUOP_ADD);
"""
data = (inc / 'datapath.v').read_bytes()
assert data.count(new) == 1 and data.count(old) == 0
assert data.count(decl + new) == 1
# Reconstruct the old source in memory, never producing a merged RTL file.
marker = b'  wire         adder_hc;'
assert data.count(marker) == 1
restored = data.replace(decl + new, decl).replace(marker, old + marker)
include_re = rb'^\s*`include\s+"([^"]+)"'
entry = re.findall(include_re, (cpu / 'y80e_core.v').read_bytes(), re.M)
assert entry == [b'version.v', b'hierarchy.v']
parts = [entry[0]] + re.findall(include_re, (inc / 'hierarchy.v').read_bytes(), re.M)
files = [n.decode() for n in parts]
assert files == ['version.v','defines.v','control.v','datapath.v','alu_log.v','alu_math.v',
                 'alu_shft.v','aluamux.v','alubmux.v','aluout.v','extint.v','machine.v','y80_top.v']
sha = hashlib.sha256(b''.join(restored if n == 'datapath.v' else (inc/n).read_bytes() for n in files)).hexdigest()
assert sha == '44522ea527101322f5b10c1261734cb5bc01ee1e4264f71ca0f4eb5627cf9df7', sha
assert b'wire pc_low_wrap_inc = &pc_reg[15:0];' in data
assert b'pc_inc_carry && state_reg != `sPCA' in data
print('PASS: reverse the single N6 RTL edit -> exact N5 design SHA256', sha)
# If ANY of the three unchanged exact selection comparisons is false,
# both definitions produce zero. If all are true, ALUA=1, ALUB=PC16,
# ADD has cin=0 and sub=0; neither flag nor bank affects carry16.
# Mirror actual single-chain/dummy-bit arithmetic and carry XOR tap,
# not just an assumed mathematical carry.
count = 0
for pc in range(65536):
    a, b, cin, sub = 1, pc, 0, 0
    ext = ((a << 1) | 1) + ((b << 1) | cin)
    result = (ext >> 1) & 0xffffff
    carry16 = ((result ^ a ^ b) >> 16 & 1) ^ sub
    for sel_a in (False, True):
        for sel_b in (False, True):
            for sel_add in (False, True):
                en = sel_a and sel_b and sel_add
                # When en is false actual ALU operands can be arbitrary;
                # the result is masked by the exact same guards.
                assert bool(carry16 and en) == bool(pc == 0xffff and en)
                count += 1
print(f'PASS: actual ADD carry tap versus FFFF detector, {count:,} PC/guard combinations')
# All bank values, all lower words, and both hold/increment behavior.
# Both mux arms modulo 256, including FF -> 00.
for bank in range(256):
    for low in (0,1,0xfffe,0xffff):
        pc = bank<<16 | low
        assert ((bank + (low == 0xffff)) & 255) == (((pc+1) & 0xffffff) >> 16)
print('PASS: 1,024 bank/boundary cases (all 256 upper bytes)')
print('NOTE: no RTL or Gowin simulation performed by this script.')
