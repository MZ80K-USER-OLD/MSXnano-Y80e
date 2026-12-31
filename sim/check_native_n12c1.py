#!/usr/bin/env python3
"""Source-level checks and independent models, not compiled HDL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
d=(src/'datapath.v').read_text()
old='  wire ctrl_rel = native_ctrl && page_is_main &&'
new='  // N12c1: relative branches retain the persistent PC width. A width\n  // suffix does not change ADL for JR/DJNZ or their signed displacement.\n  wire ctrl_rel = adl_mode && page_is_main &&'
assert d.count(new)==1
base=root.parent/'native_N12b/fpga/Y80e_ADL/core_src'
if base.is_dir():
    assert d.replace(new,old)==(base/'datapath.v').read_text()
    assert all(f.read_bytes()==(base/f.name).read_bytes() for f in src.glob('*.v') if f.name!='datapath.v')
    print('PASS exact N12b RTL diff: one PC width predicate, all other RTL identical')
def exp(name):
    return re.search(r'\b'+name+r'\s*=\s*([^;]+);',d)[1].strip()
e=re.sub(r"8'h([0-9a-f]+)",lambda x:'0x'+x[1],exp('ctrl_rel')).replace('&&',' and ').replace('||',' or ')
c=compile(' '.join(e.split()),'ctrl_rel','eval')
ops={0x10,0x18,0x20,0x28,0x30,0x38}
n=0
for adl,prefix,page,opcode in product(range(2),range(5),range(16),range(256)):
    env=dict(adl_mode=adl,page_is_main=page==0,inst_reg=opcode)
    actual=bool(eval(c,{'__builtins__':{}},env))
    assert actual==(adl==1 and page==0 and opcode in ops)
    n+=1
print(f'PASS relative decode: {n:,} mode / suffix / page / opcode cases')
for s in (
 "wire [8:0] pc_rel_low_sum = {1'b0, pc_reg[7:0]} + {1'b0, din0_reg};",
 "(!( |pc_reg[15:8]) && !pc_rel_low_sum[8])".replace('!( |','!(|'),
 "((&pc_reg[15:8]) && pc_rel_low_sum[8]);",
 "wire [7:0] pc_rel_adjusted = din0_reg[7] ? pc_dec_bank : pc_inc_bank;",
 "(ctrl_rel && state_reg == `sPCA)",
 "({8{pc_bank_take[0]}} & pc_rel_bank)",
 "wire pc_bank_step = pc_inc_carry && state_reg != `sPCA;",
):
    assert s in d,s
# Carry/borrow logic, checked independently against signed 24-bit addition.
# All 256 offsets at both boundary pages and representative interior pages,
# with every low byte and upper bank values including both 24-bit wraps.
n=0
for bank,high,lo,disp in product((0,1,2,127,254,255),(0,1,127,254,255),range(256),range(256)):
    pc=(bank<<16)|(high<<8)|lo
    carry=(lo+disp)>255
    neg=bool(disp&128)
    wrap=(high==0 and not carry) if neg else (high==255 and carry)
    nextbank=(bank+(-1 if neg else 1))&255 if wrap else bank
    signed=disp-256 if neg else disp
    assert nextbank==(((pc+signed)&0xffffff)>>16)
    n+=1
print(f'PASS extracted PC boundary equations against signed addition: {n:,} cases')
# Existing control tables: conditional branch vs fall-through, DJNZ commit
# occurs only when its temporary flag permits it, and IF follows PCO.
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})").replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
for op in ops:
    t=table('state_nxt',op,0)
    assert t['DEC1']=='`sOF1B' and t['PCA']=='`sPCO' and t['PCO']=='`sIF1A'
    if op in (0x10,0x18):assert t['OF1B']=='`sPCA'
    else:assert '`sPCA : `sIF1A' in t['OF1B']
    assert table('pc_sel',op,0)['PCA']==('(tflg_reg) ? `PC_NUL : `PC_LD' if op==0x10 else '`PC_LD')
    assert table('tran_sel',op,0)['PCO']=='`TRAN_IF'
print('PASS actual JR / four JR cc / DJNZ control paths')
# Reuse independent DB/DW source assembler; verify both exact binaries.
s=(root/'sim/check_native_n12.py').read_text(); ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
def com(name):
    b,l=ns['assemble'](name+'.ASM')
    assert bytes(b)==(root/'tests'/f'{name}.COM').read_bytes() and len(b)<0x8000
    return b,l
b,l=com('ADL33R')
groups=0
widths=(('DEF',None),('SIS',0x40),('LIS',0x49),('SIL',0x52),('LIL',0x5b))
branches=(('JR',0x18,1),)+tuple((n,op,t) for n,op in (('NZ',0x20),('Z',0x28),('NC',0x30),('C',0x38),('DJNZ',0x10)) for t in (0,1))
# Independently interpret the bank-stub installer (simple ADL LDs and JP).
# This is not a CPU emulator. It verifies that the bytes to be written,
# including the old faulty target, return to COM code instead of arbitrary RAM.
for (key,px),direction,(opname,op,taken) in product(widths,('UP','DOWN'),branches):
    tag=f'{key}_{direction}_{opname}_{taken}'; ret=l['return_'+tag]
    groups+=1; i=l['step'+str(groups+1)]-0x100
    mem={};A=H=L=B=0;Z=C=False
    while True:
        o=b[i];i+=1
        if o==0x3e:A=b[i];i+=1
        elif o==0x21:L,H,hi=b[i:i+3];assert hi==0;i+=3
        elif o==0x32:
            addr=int.from_bytes(b[i:i+3],'little');i+=3
            assert addr>>16 in (1,2)
            mem[addr]=A
        elif o==0x7d:A=L
        elif o==0x7c:A=H
        elif o==0x06:B=b[i];i+=1
        elif o==0xaf:A=0;Z=True;C=False
        elif o==0xb7:Z=A==0;C=False
        elif o==0x37:C=True
        elif o==0xc3:
            start=int.from_bytes(b[i:i+3],'little');i+=3;break
        else:raise AssertionError((tag,hex(o)))
    assert i==ret-0x100
    if px is not None:assert mem[start]==px
    p=start+(px is not None);assert mem[p]==op
    x=mem[p+1];x=x-256 if x&128 else x
    after=p+2;target=after+x;alias=(start&0xff0000)|(target&0xffff)
    assert start>>16 != target>>16
    expected_taken={0x18:True,0x20:not Z,0x28:Z,0x30:not C,0x38:C,0x10:B!=1}[op]
    assert expected_taken==bool(taken)
    for addr,marker in ((after,0x42),(target,0x71),(alias,0xe1)):
        assert bytes(mem[addr+j] for j in range(6))==bytes((0x3e,marker,0x40,0xc3,ret&255,ret>>8))
    assert bytes(b[i:i+2])==bytes((0xfe,0x71 if taken else 0x42))
assert groups==110
print(f'PASS ADL33R independent assembly and private-memory stub checks: {groups} cases / {len(b):,} bytes')
b,l=com('ADL33X')
groups=0
for origin,(key,px),(reg,pg) in product(range(2),widths,(('IX',0xdd),('IY',0xfd))):
    tag=f'{reg}_{"A" if origin else "Z"}_{key}'
    seq=b''.join(bytes((() if px is None else (px,))+(pg,op)+imm) for op,imm in (
        (0x26,(0x12,)),(0x2e,(0xfe,)),(0x24,()),(0x2c,()),(0x25,()),(0x2d,()),
        (0x44,()),(0x4d,()),(0x61,()),(0x68,()),(0x7c,()),(0x85,()),(0x8c,()),
        (0x95,()),(0x9c,()),(0xa5,()),(0xac,()),(0xb5,()),(0xbc,())))
    assert seq in b and 'fail_'+tag+'_CP_Z' in l
    assert 'fail_'+tag+'_MEM_HL' in l and 'fail_'+tag+'_MEM_KEEP' in l
    groups+=1
assert groups==20
print(f'PASS ADL33X independent assembly, 20 index-byte and 20 memory-byte groups / {len(b):,} bytes')
p=root/'tests'
bat=(p/'RUN12C1.BAT').read_bytes()
assert bat==(p/'RUN12B.BAT').read_bytes()+b'ADL33R\r\nADL33X\r\n'
assert len(set(bat.splitlines()))==len(bat.splitlines())==57
assert all((p/(x.decode()+'.COM')).is_file() for x in bat.splitlines())
print('PASS RUN12C1: previous 55 + 2 new = 57 unique COMs')
print('LIMIT: source/model and assembled-byte checks only; no HDL/Gowin/board simulation.')
