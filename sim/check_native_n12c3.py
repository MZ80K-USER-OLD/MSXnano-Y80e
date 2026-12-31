#!/usr/bin/env python3
"""Source-level checks of N12c3 decode and existing frame sequencer.
Not an executed RTL simulation; no synthesis/timing claim.
"""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1];src=root/'fpga/Y80e_ADL/core_src'
d=(src/'datapath.v').read_text()
old1='  wire mixed_rst = (prefix_valid || im0_mixed) && page_is_main && op_rst;'
new1='''  // N12c3: MADL=1 also saves the originating mode on a bare RST.
  // The destination still follows data_long (ADL if no suffix).
  wire mixed_rst = (prefix_valid || im0_mixed || madl_mode) &&
                   page_is_main && op_rst;'''
old2='''  wire stack_main_push_op = op_push_main ||
                           (native_ctrl && (op_call || op_rst));'''
new2='''  // Mixed CALL/RST already repeat WR1B with mix_push_phase.
  // Do not also request the ordinary third-byte loop on their final
  // WR1B (including MADL bare RST and mixed IM0 CALL/RST).
  wire stack_main_push_op = op_push_main ||
                           (native_ctrl && !im0_mixed &&
                            (op_call || (op_rst && !madl_mode)));'''
assert d.count(new1)==d.count(new2)==1
base=root.parent/'native_N12c1/fpga/Y80e_ADL/core_src'
if base.is_dir():
    assert d.replace(new1,old1).replace(new2,old2)==(base/'datapath.v').read_text()
    assert all(f.read_bytes()==(base/f.name).read_bytes() for f in src.glob('*.v') if f.name!='datapath.v')
    print('PASS exact N12c1 RTL diff: two predicates only; no TRAP logic')
# Compile actual binary RTL expressions (restricted syntax).
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",(src/'defines.v').read_text())}
def expr(n):
    return re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',d)[1].strip()
def compile_expr(e):
    e=re.sub(r"\d+'[dhb]([0-9a-fA-F]+)",lambda m:str(int(m[1],{'d':10,'h':16,'b':2}[m[0].split("'")[1][0]])),e)
    e=re.sub(r'`(\w+)',lambda m:str(macros[m[1]]),e)
    e=re.sub(r'\b([A-Za-z_]\w*)\[(\d+)\]',r'((\1>>\2)&1)',e)
    e=e.replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'!(?!=)',' not ',e)
    e=' '.join(e.split())
    if '?' in e:
        a,b=e.split('?',1);b,c=b.split(':',1);e=f'({b} if {a} else {c})'
    return compile(e,'<extracted RTL>','eval')
names=['native_ctrl','mixed_call','mixed_rst','mixed_push','mix_dest_long','ctrl_call','ctrl_rst',
       'stack_main_push_op','mix_push_long','mix_push_loop','dout_mix_payload','dout_mix_pcu',
       'dout_mix_pch','dout_mix_pcl','dout_mix_mode','stack_loop','stack_use_long']
f={n:compile_expr(expr(n)) for n in names if n!='stack_use_long'}
def ev(n,e):return eval(f[n],{'__builtins__':{}},e)
def upd(e,*ns):
    for n in ns:e[n]=ev(n,e)
# Registered raw opcode classes; decode exact all 256.
ops={}
for n in ('op_call','op_rst','op_push_main'):
    a=re.search(r'\b'+n+r' <= (?!1\'b0)([^;]+);',d)[1]
    ops[n]=compile_expr(a)
n=0
for page,op,adl,madl,px in product(range(16),range(256),range(2),range(2),(None,0x40,0x49,0x52,0x5b)):
    for im0 in (False,True):
        if im0 and (page!=0 or op not in (0xcd,0xc7,0xcf,0xd7,0xdf,0xe7,0xef,0xf7,0xff) or not adl or not madl or px is not None):continue
        e=dict(adl_mode=adl,madl_mode=madl,prefix_valid=px is not None,im0_mixed=im0,page_is_main=page==0,
               data_long=adl if px is None else bool(px&8),imm_long=adl if px is None else bool(px&16))
        for k,c in ops.items():e[k]=eval(c,{'__builtins__':{}},{'data_in':op})
        call=op==0xcd or op&0xc7==0xc4;rst=op&0xc7==0xc7
        assert e['op_call']==call and e['op_rst']==rst and e['op_push_main']==(op&0xcf==0xc5)
        upd(e,*names[:8])
        mixed_call=page==0 and call and (px is not None or im0)
        mixed_rst=page==0 and rst and (px is not None or im0 or madl)
        assert bool(e['mixed_call'])==mixed_call and bool(e['mixed_rst'])==mixed_rst
        assert bool(e['ctrl_rst'])==(page==0 and rst and (adl or px is not None or madl or im0))
        assert bool(e['ctrl_call'])==(page==0 and call and (adl or px is not None or im0))
        # No simultaneous ordinary and mixed WR1B-loop ownership.
        if page==0:
            assert not(e['mixed_push'] and e['stack_main_push_op'])
            assert bool(e['stack_main_push_op'])==(e['op_push_main'] or (adl and px is None and not im0 and (call or (rst and not madl))))
        n+=1
print(f'PASS actual decoder predicates: {n:,} mode/page/opcode/suffix/IM0 cases')
# Model exact mixed WR1A/WR1B phase and byte choices (including IM0 origin),
# using extracted equations. Independent expected frame order and addresses.
def frame(origin,dest,madl,px,im0,pc,sp0,sps0,mbase):
    adl=1 if im0 else origin
    e=dict(adl_mode=adl,madl_mode=madl,prefix_valid=px is not None,im0_mixed=im0,
           page_is_main=True,op_call=False,op_rst=True,op_push_main=False,data_long=dest,imm_long=dest)
    upd(e,*names[:8])
    mixed=bool(madl or px is not None or im0)
    assert bool(e['mixed_push'])==mixed
    # The unaffected ordinary RST still uses the legacy 2/3-byte route.
    assert bool(e['stack_main_push_op'])==(origin and not mixed)
    if not mixed:return
    e.update(mix_push_phase=0 if origin and dest else 1,mix_frame_push=True,
             stack_main_page=True,ctrl_irq=False,mixed_irq=False,ctrl_iret=False,
             mixed_ret=False,mix_ret_adl=False,pea24=False,
             stack_wr1b=True,stack_rd2b=False,stack_wr2b=False,
             stack_main_pop_op=False,stack_index_page=False,stack_index_extra=False,
             stack_page=True,stack_ex_extra=False,stack_third=False)
    a=sp0;b=sps0;got=[]
    def push(lng,val):
        nonlocal a,b
        if lng:a=(a-1)&0xffffff;got.append((a,val))
        else:b=(b-1)&0xffff;got.append((mbase<<16|b,val))
    nxt=ev('mix_push_long',e)
    for step in range(4):
        e['state_reg']=macros['sWR1A'];upd(e,'dout_mix_payload','dout_mix_pcu','dout_mix_pch','dout_mix_pcl')
        sel=[e[k] for k in ('dout_mix_pcu','dout_mix_pch','dout_mix_pcl')]
        assert sum(sel)==1
        push(nxt,[(pc>>16)&255,(pc>>8)&255,pc&255][sel.index(True)])
        nxt=ev('mix_push_long',e)
        e['state_reg']=macros['sWR1B'];upd(e,'mix_push_loop')
        e['stack_main_extra']=bool(e['stack_main_push_op']) # WR1B
        assert bool(ev('stack_loop',e))==bool(e['mix_push_loop'])
        if not e['mix_push_loop']:break
        e['mix_push_phase']+=1
    else:raise AssertionError('mixed stack loop did not terminate')
    e['state_reg']=macros['sWR2A'];assert ev('dout_mix_mode',e) and nxt
    push(nxt,2|origin)
    ref=[]
    for lng,val in ([(1,pc>>16)] if origin and dest else [])+[(dest,(pc>>8)&255),(dest,pc&255)]+([(1,pc>>16)] if origin and not dest else [])+[(1,2|origin)]:
        ref.append((lng,val))
    a=sp0;b=sps0;want=[]
    for lng,val in ref:
        if lng:a=(a-1)&0xffffff;want.append((a,val))
        else:b=(b-1)&0xffff;want.append((mbase<<16|b,val))
    assert want==got,(origin,dest,madl,px,im0,got,want)
n=0
for origin,madl,kind,lo,sps,mbase,pc_lo in product(range(2),range(2),range(4),(0,1,2,3,0xfffe,0xffff),(0,1,2,0xf000,0xffff),(1,0x92),(0,0x1234,0xffff)):
    if kind==3 and not madl:continue # mixed IM0 only
    dest=origin if kind==0 else int(kind>=2)
    px=None if kind in (0,3) else ((0x5b if dest else 0x52) if origin else (0x49 if dest else 0x40))
    frame(origin,dest,madl,px,kind==3,((0x86 if origin else mbase)<<16)|pc_lo,0x030000|lo,sps,mbase)
    n+=1
print(f'PASS extracted mixed frame phase/loop/byte selects vs independent reference: {n:,} boundary cases')
# Actual raw CONTROL tables for every RST (and mixed IM0 CALL's shared route).
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})").replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
for op in [0xc7+8*i for i in range(8)]+[0xcd]:
    for var,st,want in [('state_nxt','WR1A','sWR1B'),('state_nxt','WR1B','sWR2A'),('wr_addr','WR1B','WREG_SP'),('tran_sel','WR1B','TRAN_STK'),('pc_sel','WR2B','PC_LD'),('tran_sel','WR2B','TRAN_IF'),('alua_sel','WR1A','ALUA_M1'),('alub_sel','WR1A','ALUB_SP'),('aluop_sel','WR1A','ALUOP_ADD')]:
        assert table(var,op,0)[st]=='`'+want,(op,var,st)
print('PASS 8 RST + CALL raw CONTROL stack paths')
# Independently assemble DB/DW source, compare COM and case definitions.
s=(root/'sim/check_native_n12.py').read_text();ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
b,l=ns['assemble']('ADL34R.ASM');b=bytes(b)
assert b==(root/'tests/ADL34R.COM').read_bytes() and len(b)<0x8000
for i,(v,(key,px),madl) in enumerate(product(range(8),(('DEF',None),('LIL',0x5b)),range(2)),1):
    tag=f'{i:02X}_RST{v*8:02X}_{key}_M{madl}'
    ret=l['after_'+tag]-0x100
    seq=bytes((() if px is None else (px,))+(0xc7+8*v,))
    assert b[ret-len(seq):ret]==seq
    assert 'case_'+tag in l
p=root/'tests';bat=(p/'RUN12C3.BAT').read_bytes()
assert bat==(p/'RUN12C1.BAT').read_bytes()+b'ADL34R\r\n'
assert len(set(bat.splitlines()))==len(bat.splitlines())==58
assert all((p/(x.decode()+'.COM')).is_file() for x in bat.splitlines())
print('PASS ADL34R independent assembly / 32 exact RST instructions; RUN12C3 = 58 unique COMs')
print('LIMIT: extracted source/model checks only, no compiled RTL, Gowin or hardware.')
