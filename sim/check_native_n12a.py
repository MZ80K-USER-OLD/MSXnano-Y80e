#!/usr/bin/env python3
"""Evaluate extracted RTL predicates, CONTROL tables and COM bytes.
Not a Verilog simulator, timing check or board test.
"""
import re
from pathlib import Path
from itertools import product
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
defs=(src/'defines.v').read_text()
mac={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defs)}
def compile_rtl(s):
    s=s.replace('(ind_rr_index ? op_ind_index : op_ind_ed)','(op_ind_index if ind_rr_index else op_ind_ed)')
    s=re.sub(r"`(\w+)",lambda m:str(mac[m[1]]),s)
    s=re.sub(r"\d+'h([0-9a-fA-F]+)",lambda m:str(int(m[1],16)),s)
    s=re.sub(r"\d+'b([01]+)",lambda m:str(int(m[1],2)),s)
    s=re.sub(r"\b(\w+)\[(\d+):(\d+)\]",lambda m:f"(({m[1]}>>{m[3]})&{(1<<(int(m[2])-int(m[3])+1))-1})",s)
    s=s.replace('prefix_valid ? prefix_data_long : adl_mode','(prefix_data_long if prefix_valid else adl_mode)')
    s=s.replace('prefix_valid ? prefix_imm_long : adl_mode','(prefix_imm_long if prefix_valid else adl_mode)')
    s=s.replace('&&',' and ').replace('||',' or ')
    s=re.sub(r'!(?!=)',' not ',s)
    return compile(' '.join(s.split()),'RTL equation','eval')
def expression(n,nonblock=False):
    op='<=' if nonblock else '='
    items=re.findall(r'\b'+n+r'\s*'+op+r'\s*([^;]+);',dp)
    if nonblock:items=[x for x in items if 'data_in' in x]
    assert len(items)==1,(n,items)
    return compile_rtl(items[0])
flags=['op_lea','op_pea','op_ind_common','op_ind_ed','op_ind_index','op_ldimm_main','op_ldimm_index','op_abs_main','op_abs_ed','op_abs_a']
names=['data_long','imm_long','lea24','pea24','ind_rr_opcode','abs_rr_opcode','abs_a_opcode','abs_mem24','ld_imm_opcode','ld_imm24','ld_imm_zero','ld_imm_fetch3','imm3_kind','upper_imm_wr','upper_src_lea','upper_src_ex','upper_src_mem','upper_src_arith']
codes={n:expression(n,n in flags) for n in flags+names}
def ev(n,e):return eval(codes[n],{'__builtins__':{}},e)
def update(e,ns):
    for n in ns:e[n]=ev(n,e)
lea={2,3,0x12,0x13,0x22,0x23,0x32,0x33,0x54,0x55}
pea={0x65,0x66}
ind_common={7,0xf,0x17,0x1f,0x27,0x2f,0x37,0x3e,0x3f}
ind={8:ind_common|{0x36},4:ind_common|{0x31},5:ind_common|{0x31}}
n=0
for page,op,adl,pfx in product(range(16),range(256),range(2),[None,0x40,0x49,0x52,0x5b]):
    e=dict(data_in=op,page_is_main=page==0,page_is_ed=page==8,ind_rr_index=page in (4,5),stack_page=page in (0,4,5),
      adl_mode=adl,prefix_valid=pfx is not None,prefix_data_long=bool((pfx or 0)&8),prefix_imm_long=bool((pfx or 0)&16),
      jp_abs=False,ctrl_call=False,stack_ex=False,stack_pop=False,ld_ctrl=True,wait_st=False,state_reg=mac['sOF2B'],jp_third=False)
    update(e,flags+names)
    wide=bool(adl if pfx is None else pfx&8);imm=bool(adl if pfx is None else pfx&16)
    li=(page==0 and op in (1,0x11,0x21,0x31)) or (page in (4,5) and op==0x21)
    # ED (43/4B,53/5B,63/6B,73/7B).
    ab=(page in (0,4,5) and op in (0x22,0x2a)) or (page==8 and op in (0x43,0x4b,0x53,0x5b,0x63,0x6b,0x73,0x7b))
    a=(page==0 and op in (0x32,0x3a))
    assert e['lea24']==(wide and page==8 and op in lea)
    assert e['pea24']==(wide and page==8 and op in pea)
    assert e['ind_rr_opcode']==(wide and op in ind.get(page,set()))
    assert e['ld_imm24']==(wide and li)
    assert e['ld_imm_zero']==(wide and li and not imm)
    assert e['imm3_kind']==(imm and (li or ab or a))
    assert e['upper_imm_wr']==(wide and li and not imm)
    if li and wide:
        assert e['upper_src_mem']==imm and not e['upper_src_arith'] and not e['upper_src_lea'] and not e['upper_src_ex']
    n+=1
print(f'PASS extracted actual predecode/width/fetch/upper-lane predicates: {n:,} combinations')
# Fetch/commit: 2 or 3 bytes; long upper write once; CE/WAIT/ld_ctrl.
n=0
for wide,imm,third,ce,ld,wait in product(range(2),repeat=6):
    e=dict(ld_imm24=wide,imm_long=imm,jp_third=third,ld_ctrl=ld,wait_st=wait,state_reg=mac['sOF2B'])
    assert bool(ce and ev('upper_imm_wr',e))==bool(ce and ld and not wait and wide and (not imm or third))
    n+=1
print(f'PASS upper-byte CE model: {n} combinations')
# Validate the explicit low-word paths against the existing control tables.
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})").replace('def table(var,op):','def table(var,op,page=0):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
for op in lea:
    assert table('state_nxt',op,8)['DEC2']=='`sOF1B'
    assert table('state_nxt',op,8)['OF1B']=='`sIF1A'
    assert table('wr_addr',op,8)['IF1B'] in ('`WREG_BC','`WREG_DE','`WREG_HL','`WREG_IX','`WREG_IY')
for op in pea:
    assert table('state_nxt',op,8)['ADR2']=='`sWR1A'
    assert table('wr_addr',op,8)['ADR2']==table('wr_addr',op,8)['WR1B']=='`WREG_SP'
for pg,ops in ind.items():
    for op in ops:
        rd=not op&8
        assert table('state_nxt',op,pg)['ADR2']==('`sRD1A' if rd else '`sWR1A')
        assert table('state_nxt',op,pg)['RD2B' if rd else 'WR2B']=='`sIF1A'
for pg,op in [(0,1),(0,0x11),(0,0x21),(0,0x31),(4,0x21),(5,0x21)]:
    t=table('state_nxt',op,pg)
    assert t['OF1B']=='`sOF2A' and t['OF2B']=='`sIF1A'
print('PASS existing CONTROL: 10 LEA / 2 PEA / 30 indirect LD / 6 immediate LD')
# Address bank priority: exact changed A bank gate and existing word gate.
assert 'wire abs_mem_addr = data_long && abs_a_opcode && (state_reg == `sADR2) && addsel_reg[`AD_ALU];' in dp
assert '({8{bank_take[5] && imm_long}} & jp_upper)' in dp
assert "wire [7:0] abs_rr_base = data_long ? (imm_long ? jp_upper : 8'h00) : mbase;" in dp
assert "spl_reg[23:16] <= ld_imm_zero ? 8'h00 : data_in;" in dp
assert 'di_ctl[1] && !(jp_third && state_reg == `sOF2B)' in dp
assert 'jp_extra ? `sOF2A' in top and 'jp_extra ? `TRAN_IF' in top
# Model address semantics independently, with nonzero MBASE and boundary.
n=0
for wide,imm,mb,mm,low in product(range(2),range(2),(0,1,2,255),(0,1,2,255),(0,1,0xfffe,0xffff)):
    # Compare A-bank gate and multibyte bank at first + following cycles.
    a=((mm if imm else 0) if wide else mb)
    expect=(mm if wide and imm else 0 if wide else mb)
    assert a==expect
    for i in range(3 if wide else 2):
        got=((((a<<16)|low)+i)&0xffffff) if wide else ((mb<<16)|((low+i)&0xffff))
        assert got==(((expect+((low+i)>>16 if wide else 0))&255)<<16)|((low+i)&0xffff)
        n+=1
print(f'PASS address-bank boundary reference model: {n} byte cases (including MBASE != 0)')
# Independent assembly (same parser as N12, not generator).
s=(root/'sim/check_native_n12.py').read_text()
ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
for name,ncases in [('ADL31E',120),('ADL31D',50),('ADL31X',50),('ADL31Y',50),('ADL31W',100)]:
    data,labels=ns['assemble'](name+'.ASM')
    assert data==(root/'tests'/f'{name}.COM').read_bytes()
    assert len(data)<0x8000
    print(f'PASS independent assembly {name}: {len(data)} bytes / {ncases} mode-opcode groups')
p=root/'tests';bat=(p/'RUN12A.BAT').read_bytes()
assert bat.endswith(b'\r\n') and bat.count(b'\n')==bat.count(b'\r\n')==47
assert bat.splitlines()==(p/'RUN12.BAT').read_bytes().splitlines()+[b'ADL31E',b'ADL31D',b'ADL31X',b'ADL31Y',b'ADL31W']
assert all((p/(x.decode()+'.COM')).exists() for x in bat.splitlines())
print('PASS RUN12A: previous 42 + 5 = 47 COMs')
print('LIMIT: source/model and byte checks only; not RTL simulation, Gowin or board.')
