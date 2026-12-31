#!/usr/bin/env python3
"""N12 source/control-table audits and independent JP mode/branch model.
Not a Verilog simulator or a Gowin timing report.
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
def expr(n):
    return re.search(r'\b'+n+r'\s*=\s*([^;]+);',dp)[1].strip()
def comp(n):
    s=" ".join(expr(n).split())
    s=re.sub(r"`(\w+)",lambda m:str(mac[m[1]]),s)
    s=re.sub(r"\d+'h([a-fA-F0-9]+)",lambda m:str(int(m[1],16)),s)
    if '?' in s:
        cond,rest=s.split('?');a,b=rest.split(':');s=f'({a} if {cond} else {b})'
    s=s.replace('&&',' and ').replace('||',' or ')
    s=re.sub(r'!(?!=)',' not ',s)
    return compile(s.strip(),n,'eval')
code={n:comp(n) for n in ('data_long','imm_long','jp_abs','ctrl_indirect','jp_commit','jp_indirect_commit','ctrl_indirect_bank','imm3_kind')}
def ev(n,e):return eval(code[n],{'__builtins__':{}},e)
# All opcodes/pages; verify the new route is disjoint from ED/CB/DDCB/FDCB.
n=0
for pg,op,adl,pfx in product(range(9),range(256),range(2),[None,0x40,0x49,0x52,0x5b]):
    e=dict(page_is_main=pg==0,stack_page=pg in (0,4,5),inst_reg=op,
      op_jpu=op==0xc3,op_jpc=op in range(0xc2,0x100,8),adl_mode=adl,prefix_valid=pfx is not None,
      prefix_data_long=bool((pfx or 0)&8),prefix_imm_long=bool((pfx or 0)&16),
      ctrl_call=0,ld_imm24=0,ld_imm_sil3=0,abs_mem24=0)
    e.update({k:ev(k,e) for k in ('data_long','imm_long','jp_abs','ctrl_indirect')})
    assert e['jp_abs']==(pg==0 and (op==0xc3 or ((adl or pfx is not None) and op in range(0xc2,0x100,8))))
    assert e['ctrl_indirect']==(pg in (0,4,5) and op==0xe9 and bool(adl or pfx is not None))
    assert ev('imm3_kind',e)==bool(e['jp_abs'] and e['imm_long'])
    n+=1
print(f'PASS extracted opcode/page/width predicates: {n:,} combinations')
# Existing CONTROL tables must take PCA only on true; false advances to IF1A.
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})").replace('def table(var,op):','def table(var,op,page=0):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
flags=['zero_bit','zero_bit','carry_bit','carry_bit','par_bit','par_bit','sign_bit','sign_bit']
for i,op in enumerate(range(0xc2,0x100,8)):
    for var,want1,want0 in [('state_nxt','`sPCA','`sIF1A'),('tran_sel','`TRAN_IDL','`TRAN_IF')]:
        a=table(var,op)['OF2B']
        m=re.fullmatch(r'\(\s*(!?)\s*(\w+)\s*\)\s*\?\s*(`\w+)\s*:\s*(`\w+)',a)
        assert m and bool(m[1])==(i%2==0) and m[2]==flags[i] and m[3]==want1 and m[4]==want0,(hex(op),var,a)
    assert table('pc_sel',op)['PCA']=='`PC_LD'
    assert table('state_nxt',op)['PCA']=='`sPCO'
    assert table('tran_sel',op)['PCO']=='`TRAN_IF'
for pg,reg in ((0,'HL'),(4,'IX'),(5,'IY')):
    decode='DEC1' if pg==0 else 'DEC2'
    assert table('state_nxt',0xe9,pg)[decode]=='`sPCO'
    assert table('alub_sel',0xe9,pg)[decode]=='`ALUB_'+reg
    assert table('add_sel',0xe9,pg)[decode]=='`ADD_ALU'
    assert table('aluop_sel',0xe9,pg)[decode]=='`ALUOP_PASS'
    assert table('pc_sel',0xe9,pg)['PCO']=='`PC_LD'
    assert table('tran_sel',0xe9,pg)['PCO']=='`TRAN_IF'
print('PASS actual CONTROL: 8 conditional JP / 3 register-indirect JP paths')
# State/mode enable model with CE, WAIT, false branch, nonzero MBASE.
n=0
for origin,dest,kind,taken,ce,ld,wait,mb,bank,low in product(range(2),range(2),('absolute','indirect'),range(2),range(2),range(2),range(2),(0,1,255),(0,2,255),(0,1,0xffff)):
    st='sPCO' if kind=='indirect' and taken else 'sPCA' if kind=='absolute' and taken else 'sIF1A'
    e=dict(jp_abs=kind=='absolute',ctrl_indirect=kind=='indirect',state_reg=mac[st],ld_ctrl=ld,wait_st=wait,
        data_long=dest,rr_step_upper=bank,mbase=mb)
    active=bool(ce and (ev('jp_commit',e) or ev('jp_indirect_commit',e)))
    expected=bool(ce and ld and not wait and taken)
    assert active==expected
    assert ev('ctrl_indirect_bank',e)==(bank if dest else mb)
    # Deliberate independent reference for mode and destination.
    mode=dest if active else origin
    assert mode==(dest if expected else origin)
    if active:assert ((ev('ctrl_indirect_bank',e)<<16)|low)==((bank if dest else mb)<<16)|low
    n+=1
for phrase in (
 'else if ((jp_commit || jp_indirect_commit) && prefix_valid) adl_mode <= data_long;',
 'pc_reg <= {data_long ? (imm_long ? jp_upper : mbase) : mbase,',
 '({8{pc_bank_take[1]}} & ctrl_indirect_bank)',
 '({8{bank_take[7]}} & ctrl_indirect_bank)',
 '(ctrl_indirect && state_reg == `sPCO)',
 'if (jp_third && state_reg == `sOF2A)',
 'if (state_reg == `sOF2B && imm3_kind)',
):assert phrase in dp,phrase
assert 'jp_extra ? `sOF2A' in top and 'jp_extra ? `TRAN_IF' in top
print(f'PASS commit/WAIT/mode/target-bank model: {n:,} combinations')
# Check assembled DB/DW independent of generator, all labels and CRLF.
def assemble(fname):
    lines=(root/'tests/SOURCE'/fname).read_text().splitlines()
    pc=0x100;labels={};entries=[]
    for line in lines:
        line=line.split(';')[0].strip()
        if not line or line.startswith('org '):continue
        if line.endswith(':'):labels[line[:-1]]=pc;continue
        op,data=line.split(None,1)
        if op=='db':
            b=bytes(int(x.rstrip('hH'),16) for x in data.split(','));entries.append(b);pc+=len(b)
        elif op=='dw':
            entries.append(data);pc+=2
        else:raise AssertionError(line)
    out=bytearray()
    for x in entries:
        if isinstance(x,bytes):out.extend(x)
        else:
            m=re.fullmatch(r'(\w+)([+-]\d+)?',x)
            out.extend((labels[m[1]]+int(m[2] or 0)).to_bytes(2,'little'))
    return out,labels
for name,ncases in [('ADL30J',64),('ADL30R',12)]:
    b,labels=assemble(name+'.ASM')
    assert b==(root/'tests'/f'{name}.COM').read_bytes()
    assert sum(k.startswith('return_') for k in labels)==ncases
    print(f'PASS independent assembly {name}: {len(b)} bytes / {ncases} cases')
p=root/'tests'
bat=(p/'RUN12.BAT').read_bytes()
assert bat.endswith(b'\r\n') and bat.count(b'\n')==bat.count(b'\r\n')==42
assert bat.splitlines()==(p/'RUN11D1.BAT').read_bytes().splitlines()+[b'ADL30J',b'ADL30R']
assert all((p/(x.decode()+'.COM')).exists() for x in bat.splitlines())
print('PASS RUN12: existing 40 COM + ADL30J + ADL30R = 42')
print('LIMIT: source/model and byte checks only, not RTL simulation, Gowin, or board.')
