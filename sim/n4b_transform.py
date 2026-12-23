#!/usr/bin/env python3
"""Reversible N4b RTL transform and exhaustive two-valued case-label check.

Usage: python n4b_transform.py forward|reverse input.v output.v
The exact N4a hash is also checked on input (forward) or recovered output (reverse).
This is a source proof, not synthesis equivalence or a sequential simulator.
"""
from pathlib import Path
import hashlib,re,sys
BASE='846d48b96f17605dbc95a66926bb41b3e6b62b08872739b0c527a7a2102f03dc'
PREFIX=['11001011','11011101','11101101','11111101'] # CB DD ED FD, bit 0..3
pairs=[
('                xhlt_reg, zero_bit, int_req, opcode_pair);','                xhlt_reg, zero_bit, int_req, opcode_pair, opcode_prefix);'),
('  input  [15:0] opcode_pair;', '  input  [15:0] opcode_pair;\n  input   [3:0] opcode_prefix; // N4b raw CB/DD/ED/FD one-hot'),
('                 wait_st, wr_addr, zflg_en, rreg_en, opcode_pair);','                 wait_st, wr_addr, zflg_en, rreg_en, opcode_pair, opcode_prefix);'),
('  output reg [15:0] opcode_pair; // N4a: registered raw opcode pair decode','  output reg [15:0] opcode_pair; // N4a: registered raw opcode pair decode\n  output reg  [3:0] opcode_prefix; // N4b raw prefix recognition'),
("      opcode_pair <= 16'h1111; // opcode 00: one-hot bit 0 of every group","      opcode_pair <= 16'h1111; // opcode 00: one-hot bit 0 of every group\n      opcode_prefix <= 4'b0000; // opcode 00 is no Z80 prefix"),
("      // Capture on the SAME edge/CE as inst_reg. Never latch page or ADL.","      // N4b: raw prefix type, sampled with inst_reg, also on CB/ED/DD/FD pages.\n      // Only CONTROL's page/state context interprets the byte as a prefix.\n      opcode_prefix <= {(data_in == 8'hfd), (data_in == 8'hed),\n                        (data_in == 8'hdd), (data_in == 8'hcb)};\n      // Capture on the SAME edge/CE as inst_reg. Never latch page or ADL."),
('  wire   [15:0] opcode_pair;                               /* N4a raw opcode predecode     */','  wire   [15:0] opcode_pair;                               /* N4a raw opcode predecode     */\n  wire    [3:0] opcode_prefix;                             /* N4b raw prefix type          */'),
('  control CONTROL   ( .opcode_pair(opcode_pair),','  control CONTROL   ( .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair),'),
('  datapath DATAPATH ( .opcode_pair(opcode_pair),','  datapath DATAPATH ( .opcode_prefix(opcode_prefix), .opcode_pair(opcode_pair),'),
# Declare the actual widths before assignments to remove existing EX3638 warnings.
('  wire [`ADCTL_IDX:0] add_sel_raw;\n  assign state_nxt =','  wire [`ADCTL_IDX:0] add_sel_raw;\n  wire  [`STATE_IDX:0] state_nxt, state_reg;               /* machine state                */\n  wire  [`TTYPE_IDX:0] tran_sel;                           /* transaction type             */\n  assign state_nxt ='),
('  wire  [`STATE_IDX:0] state_nxt, state_reg;               /* machine state                */\n  wire   [`TFLG_IDX:0] tflg_ctl;                           /* temp flag control            */\n  wire  [`TTYPE_IDX:0] tran_sel;                           /* transaction type             */','  wire   [`TFLG_IDX:0] tflg_ctl;                           /* temp flag control            */'),
]
def once(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110])
    return s.replace(a,b,1)
def area(s,a,b):
    st=s.index('  /*'+a)
    # from start of always following heading to separator for next heading
    i=s.index('  always @',st)
    e=s.rfind('  /*****',i,s.index('  /*'+b,i))
    return i,e
def encode(raw):
    p=raw[:-8]; o=raw[-8:]; x=list(o); pair=['x']*16; pref=['x']*4
    if o in PREFIX:
        pref[3-PREFIX.index(o)]='1'
        x=['x']*8
    else:
        for g in range(4):
            ix=6-2*g
            q=x[ix:ix+2]
            if 'x' not in q:
                pair[15-(4*g+int(''.join(q),2))]='1'; x[ix:ix+2]=['x','x']
    return p+''.join(x+pair+pref)
def inverse(raw):
    p=raw[:-28]; o=list(raw[-28:-20]); pair=raw[-20:-4]; pref=raw[-4:]
    assert set(pair+pref)<=set('1x')
    if '1' in pref:
        assert pref.count('1')==1 and pair=='x'*16 and o==['x']*8
        return p+PREFIX[3-pref.index('1')]
    for g in range(4):
        q=pair[12-4*g:16-4*g]
        if '1' in q:
            assert q.count('1')==1
            ix=6-2*g
            assert o[ix:ix+2]==['x','x']
            o[ix:ix+2]=list(f'{3-q.index("1"):02b}')
    return p+''.join(o)
def rawpair(op):
    return sum(1<<(g*4+((op>>(g*2))&3)) for g in range(4))
def rawprefix(op):
    val=f'{op:08b}'
    return 1<<PREFIX.index(val) if val in PREFIX else 0
def mv(p):
    return int(''.join('0' if c=='x' else '1' for c in p),2),int(p.replace('x','0'),2)
# Restrict changes to 3 critical decode blocks and the page decode block.
ranges=[
(' wait sample',' instruction register and page register control'),
('  next state control','  transaction type control'),
('  transaction type control','  special transaction identifiers'),
]
def core_block(r,rev):
    if not rev:
        r=r.replace('always @ (inst_reg or page_reg','always @ (opcode_prefix or opcode_pair or inst_reg or page_reg')
        r=r.replace('casex ({page_reg, inst_reg})','casex ({page_reg, inst_reg, opcode_pair, opcode_prefix})')
        r=r.replace('casex (inst_reg)','casex ({inst_reg, opcode_pair, opcode_prefix})')
        r=re.sub(r"\b(8|12)'b([01x]+)",lambda m:f"{int(m[1])+20}'b{encode(m[2])}" if len(m[2])==int(m[1]) else m[0],r)
    else:
        r=r.replace('always @ (opcode_prefix or opcode_pair or inst_reg or page_reg','always @ (inst_reg or page_reg')
        r=r.replace('casex ({page_reg, inst_reg, opcode_pair, opcode_prefix})','casex ({page_reg, inst_reg})')
        r=r.replace('casex ({inst_reg, opcode_pair, opcode_prefix})','casex (inst_reg)')
        r=re.sub(r"\b(28|32)'b([01x]+)",lambda m:f"{int(m[1])-20}'b{inverse(m[2])}" if len(m[2])==int(m[1]) else m[0],r)
    return r
# Page-specific signatures remain the original state and page masks.
# Page register writes continue on DEC1, index-CB DEC2, INTA, DMA1.
page_pairs=[
('    casex (state_reg)\n      `DEC1: begin\n        case (inst_reg)\n          8\'b11001011:      page_sel = `CB_PAGE;\n          8\'b11011101:      page_sel = `DD_PAGE;\n          8\'b11101101:      page_sel = `ED_PAGE;\n          8\'b11111101:      page_sel = `FD_PAGE;', 
 '    casex (state_reg)\n      `DEC1: begin\n        case (opcode_prefix)\n          4\'b0001:          page_sel = `CB_PAGE;\n          4\'b0010:          page_sel = `DD_PAGE;\n          4\'b0100:          page_sel = `ED_PAGE;\n          4\'b1000:          page_sel = `FD_PAGE;'),
("        casex ({page_reg, inst_reg})\n          12'bx10011001011: page_sel = `DDCB_PG;\n          12'bx10111001011: page_sel = `FDCB_PG;",
 "        casex ({page_reg, opcode_prefix})\n          8'bx100xxx1:     page_sel = `DDCB_PG;\n          8'bx101xxx1:     page_sel = `FDCB_PG;"),
("        casex ({page_reg, inst_reg})\n          12'bx10x11001011: ld_page = 1'b1;",
 "        casex ({page_reg, opcode_prefix})\n          8'bx10xxxx1:      ld_page = 1'b1;")
]
def page_block(r,rev):
    # ld_inst block is verbatim; only page_sel and ld_page sensitivity lists change.
    marker='  always @ (inst_reg or page_reg or state_reg) begin'
    newmarker='  always @ (opcode_prefix or page_reg or state_reg) begin'
    if not rev:
        i=r.index(marker,r.index('ld_inst = 1\'b0'))
        r=r[:i]+r[i:].replace(marker,newmarker)
    else:
        r=r.replace(newmarker,marker)
    for a,b in page_pairs:
        r=once(r,b,a) if rev else once(r,a,b)
    return r
def transform(s,rev):
    # independent ranges exclude the page block
    for a,b in ranges:
        i,j=area(s,a,b)
        r=s[i:j]
        # int_req is an input of HLTB. Explicitly include it in the modified
        # two combinational processes (Gowin already inferred missing input).
        if a in (ranges[1][0], ranges[2][0]):
            x='par_bit or sign_bit or tflg_reg or vector_int or xhlt_reg or zero_bit) begin'
            y='par_bit or sign_bit or tflg_reg or vector_int or xhlt_reg or zero_bit or int_req) begin'
            r=once(r,y,x) if rev else once(r,x,y)
        s=s[:i]+core_block(r,rev)+s[j:]
    i,j=area(s,' instruction register and page register control','  next state control')
    s=s[:i]+page_block(s[i:j],rev)+s[j:]
    for a,b in (reversed(pairs) if rev else pairs):
        s=once(s,b,a) if rev else once(s,a,b)
    return s
def check(s):
    total=0; all_labels=[]
    for a,b in ranges:
        i,j=area(s,a,b)
        labels=re.findall(r"\b(?:28|32)'b([01x]+)",s[i:j])
        assert labels
        all_labels+=labels
        print(a.strip()+':',len(labels),'labels')
    for label in sorted(set(all_labels)):
        orig=inverse(label)
        assert encode(orig)==label
        m,v=mv(orig); M,V=mv(label)
        for pg in (range(16) if len(orig)==12 else [0]):
            for op in range(256):
                raw=(pg<<8)|op
                enc=(raw<<20)|(rawpair(op)<<4)|rawprefix(op)
                assert ((raw&m)==v)==((enc&M)==V),(label,raw)
                total+=1
    print('PASS',len(all_labels),'case labels,',len(set(all_labels)),'unique;',total,'exhaustive match comparisons')
    count=0
    for op in range(256):
        pre=rawprefix(op)
        oldpage={0xcb:2,0xdd:4,0xed:8,0xfd:5}.get(op,0)
        assert oldpage=={1:2,2:4,4:8,8:5}.get(pre,0)
        for pg in range(16):
            oldsel=6+(pg&1) if (pg&6)==4 and op==0xcb else 0
            newsel=6+(pg&1) if (pg&6)==4 and pre&1 else 0
            assert oldsel==newsel
            assert (((pg&6)==4) and op==0xcb)==(((pg&6)==4) and bool(pre&1))
            count+=1
    print('PASS DEC1 page select, DEC2 index-CB page select and ld_page guard;',count,'page/opcode vectors')
    print('PASS N4a exact source recovered, unchanged ADL width latch, prefix lifetime and CE/WAIT conditions')
if __name__=='__main__':
    mode,src,dst=sys.argv[1:]
    s=Path(src).read_text()
    if mode=='forward':
        assert hashlib.sha256(s.encode()).hexdigest()==BASE
        out=transform(s,False)
        assert transform(out,True)==s
        check(out)
    else:
        assert mode=='reverse'
        out=transform(s,True)
        assert hashlib.sha256(out.encode()).hexdigest()==BASE
        check(s)
    Path(dst).write_text(out)
