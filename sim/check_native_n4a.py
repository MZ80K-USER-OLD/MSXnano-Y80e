#!/usr/bin/env python3
"""N4a source-level two-state equivalence of every converted case label.
This is not a synthesized netlist or actual HDL runtime test.
"""
from pathlib import Path
import re,hashlib,sys
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
pairs = [('xhlt_reg, zero_bit, int_req);', 'xhlt_reg, zero_bit, int_req, opcode_pair);'), ('  input         carry_bit;     /* carry flag                                               */\n  input         dmar_reg;', '  // N4a: 4 registered one-hot 2-bit opcode fields.\n  input  [15:0] opcode_pair;\n  input         carry_bit;     /* carry flag                                               */\n  input         dmar_reg;'), ('                 wait_st, wr_addr, zflg_en, rreg_en);', '                 wait_st, wr_addr, zflg_en, rreg_en, opcode_pair);'), ('  output  [7:0] inst_reg;      /* instruction register                                     */', '  output  [7:0] inst_reg;      /* instruction register                                     */\n  output reg [15:0] opcode_pair; // N4a: registered raw opcode pair decode'), ("      inst_reg <= 8'h00;", "      inst_reg <= 8'h00;\n      opcode_pair <= 16'h1111; // opcode 00: one-hot bit 0 of every group"), ('      inst_reg <= data_in;', "      inst_reg <= data_in;\n      // Capture on the SAME edge/CE as inst_reg. Never latch page or ADL.\n      opcode_pair <= {\n        (data_in[7:6] == 2'b11), (data_in[7:6] == 2'b10), (data_in[7:6] == 2'b01), (data_in[7:6] == 2'b00),\n        (data_in[5:4] == 2'b11), (data_in[5:4] == 2'b10), (data_in[5:4] == 2'b01), (data_in[5:4] == 2'b00),\n        (data_in[3:2] == 2'b11), (data_in[3:2] == 2'b10), (data_in[3:2] == 2'b01), (data_in[3:2] == 2'b00),\n        (data_in[1:0] == 2'b11), (data_in[1:0] == 2'b10), (data_in[1:0] == 2'b01), (data_in[1:0] == 2'b00)\n      };"), ('  wire    [7:0] inst_reg;                                  /* instruction register         */', '  wire    [7:0] inst_reg;                                  /* instruction register         */\n  wire   [15:0] opcode_pair;                               /* N4a raw opcode predecode     */'), ('  control CONTROL   ( .add_sel(add_sel_raw),', '  control CONTROL   ( .opcode_pair(opcode_pair), .add_sel(add_sel_raw),'), ('  datapath DATAPATH ( .ctrl_call(ctrl_call),', '  datapath DATAPATH ( .opcode_pair(opcode_pair), .ctrl_call(ctrl_call),'), ("  wire upper_step_wr = data_long && (state_reg == `sIF1B) && !wait_st &&\n                       (inst_reg[7:6] == 2'b00) && (inst_reg[2:0] == 3'b011);", '  wire upper_step_wr = data_long && (state_reg == `sIF1B) && !wait_st &&\n                       opcode_pair[12] && !inst_reg[2] && opcode_pair[3];'), ("  wire rr_math_kind = ((((page_reg == `MAIN_PG) || (page_reg == `DD_PAGE) ||\n                       (page_reg == `FD_PAGE)) &&\n                       (inst_reg[7:6] == 2'b00) && (inst_reg[3:0] == 4'h9)) ||\n                     ((page_reg == `ED_PAGE) && (inst_reg[7:6] == 2'b01) &&\n                       (inst_reg[2:0] == 3'b010)));", '  wire rr_math_kind = ((((page_reg == `MAIN_PG) || (page_reg == `DD_PAGE) ||\n                       (page_reg == `FD_PAGE)) &&\n                       opcode_pair[12] && opcode_pair[6] && opcode_pair[1]) ||\n                     ((page_reg == `ED_PAGE) && opcode_pair[13] &&\n                       !inst_reg[2] && opcode_pair[2]));'), ("  wire upper_step_valid = upper_step_wr &&\n                          (((page_reg == `MAIN_PG) && inst_reg[5:4] != 2'b11) ||\n                           (((page_reg == `DD_PAGE) || (page_reg == `FD_PAGE)) &&\n                            (inst_reg[5:4] == 2'b10)));", '  wire upper_step_valid = upper_step_wr &&\n                          (((page_reg == `MAIN_PG) && !opcode_pair[11]) ||\n                           (((page_reg == `DD_PAGE) || (page_reg == `FD_PAGE)) &&\n                            opcode_pair[10]));')]
for old,new in reversed(pairs):
    assert s.count(new)==1,new[:100]
    s=s.replace(new,old)
start=s.index('  /*  register write control'); end=s.index('  endmodule',start)
r=s[start:end]
assert r.count('casex ({page_reg, inst_reg, opcode_pair})')==32
assert r.count('always @ (opcode_pair or inst_reg or page_reg')==8
def inverse(p):
    page,raw,pair=p[:4],list(p[4:12]),p[12:]
    for g in range(4):
        q=pair[12-4*g:16-4*g]
        assert set(q)<=set('1x')
        if '1' in q:
            assert q.count('1')==1
            i=6-2*g
            assert raw[i:i+2]==['x','x']
            raw[i:i+2]=list(f'{3-q.index("1"):02b}')
    return page+''.join(raw)
def maskvalue(p):
    return int(''.join('0' if c=='x' else '1' for c in p),2),int(p.replace('x','0'),2)
def enc(op):
    return sum(1 << (g*4+((op>>(2*g))&3)) for g in range(4))
rawlabels=re.findall(r"28'b([01x]{28})",r)
assert len(rawlabels)==1199
count=0
# Check every original label against all 16 page values x 256 opcodes.
for label in set(rawlabels):
    old=inverse(label)
    m,v=maskvalue(old); M,V=maskvalue(label)
    for p in range(16):
        for op in range(256):
            x=p*256+op; y=(x<<16)|enc(op)
            assert ((x&m)==v)==((y&M)==V),(op,p,old,label)
            count+=1
r=re.sub(r"28'b([01x]{28})",lambda m:"12'b"+inverse(m[1]),r)
r=r.replace('casex ({page_reg, inst_reg, opcode_pair})','casex ({page_reg, inst_reg})')
r=r.replace('always @ (opcode_pair or inst_reg or page_reg','always @ (inst_reg or page_reg')
old=s[:start]+r+s[end:]
assert hashlib.sha256(old.encode()).hexdigest()=='71160cdc72fad5f492610c26c796d566cc1636295077fb6004cfab32028762af'
for n in range(256):
    x=enc(n)
    b=lambda i: bool(x&(1<<i))
    assert ((n&0xc7)==3)==(b(12) and not(n&4) and b(3))
    assert ((n&0xcf)==9)==(b(12) and b(6) and b(1))
    assert ((n&0xc7)==0x42)==(b(13) and not(n&4) and b(2))
    assert ((n&0x30)!=0x30)==(not b(11))
    assert ((n&0x30)==0x20)==b(10)
    # Four width prefixes keep the two original raw length bits.
    if n in [0x40,0x49,0x52,0x5b]:
        assert ((n>>3)&1,(n>>4)&1)==((n&8)!=0,(n&16)!=0)
if len(sys.argv)>1: Path(sys.argv[1]).write_text(old)
print(f'PASS {len(rawlabels)} converted labels, {len(set(rawlabels))} unique, {count} exhaustive page/opcode match comparisons')
print('PASS shared ADL step/math/pair qualifications across all 256 opcodes')
print('PASS exact N3d full source recovered including state ordering, original flags and prefix sequencing')
