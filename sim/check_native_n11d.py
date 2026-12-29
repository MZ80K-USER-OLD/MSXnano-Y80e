#!/usr/bin/env python3
"""Verify actual N11d control tables and extracted binary RTL equations.
The phase/stack model is not an executed Verilog simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
# Reuse the actual CONTROL table extraction, including parallel predecode.
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
q=q.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);t=ns['table']
def g(var,op,st,page):
    d=t(var,op,page)
    return d.get(st,d.get('default','?')).replace('`','')
# All eight conditions use the same raw stack route as unconditional CALL.
calls=[0xcd]+[0xc4+8*i for i in range(8)]
rets=[0xc9]+[0xc0+8*i for i in range(8)]
rsts=[0xc7+8*i for i in range(8)]
for op in calls+rsts:
    for v,st,want in (
      ('state_nxt','WR1A','sWR1B'),('state_nxt','WR1B','sWR2A'),
      ('alua_sel','WR1A','ALUA_M1'),('alub_sel','WR1A','ALUB_SP'),
      ('aluop_sel','WR1A','ALUOP_ADD'),('add_sel','WR1A','ADD_ALU'),
      ('wr_addr','WR1B','WREG_SP'),('tran_sel','WR1B','TRAN_STK'),
      ('pc_sel','WR2B','PC_LD'),('tran_sel','WR2B','TRAN_IF')):
        assert g(v,op,st,0)==want,(hex(op),v,st,g(v,op,st,0))
    a,b=('OF2A','OF2B') if op in calls else ('DEC1','ADR2')
    for v,st,want in (('alua_sel',a,'ALUA_M1'),('alub_sel',a,'ALUB_SP'),
                      ('aluop_sel',a,'ALUOP_ADD'),('wr_addr',b,'WREG_SP'),
                      ('tran_sel',b,'TRAN_STK'),('state_nxt',b,'sWR1A'),
                      ('add_sel',a,'ADD_ALU')):
        got=g(v,op,st,0)
        if op in calls[1:]:
            assert want in got,(hex(op),v,st,got)
            if st==b or v=='add_sel':assert '?' in got,(hex(op),v,st,got)
        else:assert got==want,(hex(op),v,st,got)
for op,page in [(x,0) for x in rets]+[(0x45,8),(0x4d,8)]:
    for v,st,want in (
      ('state_nxt','ADR2','sRD1A'),('tran_sel','ADR2','TRAN_STK'),
      ('alua_sel','RD1A','ALUA_ONE'),('alub_sel','RD1A','ALUB_SP'),
      ('aluop_sel','RD1A','ALUOP_ADD'),('add_sel','RD1A','ADD_ALU'),
      ('wr_addr','RD1B','WREG_SP'),('tran_sel','RD1B','TRAN_STK'),
      ('di_ctl','RD1B','DI_DI0'),('state_nxt','RD1B','sRD2A'),
      ('alua_sel','RD2A','ALUA_ONE'),('alub_sel','RD2A','ALUB_SP'),
      ('aluop_sel','RD2A','ALUOP_ADD'),('wr_addr','RD2B','WREG_SP'),
      ('di_ctl','RD2B','DI_DI1'),('pc_sel','PCA','PC_LD')):
        assert g(v,op,st,page)==want,(hex(op),v,st,g(v,op,st,page))
    st='DEC2' if page else 'DEC1'
    assert 'ADD_SP' in g('add_sel',op,st,page)
    assert 'sADR2' in g('state_nxt',op,st,page)
    if op in rets[1:]:
        assert '?' in g('state_nxt',op,st,page)
print('PASS 9 CALL, 8 RST, 9 RET and ED45/4D control tables; conditions preserve raw branch control')
# Compile the small phase and stack-bank expressions directly from RTL.
r=(root/'sim/check_native_n7c1.py').read_text().split('flags=')[0]
r=r.replace('root=Path(__file__).resolve().parents[1]',f'root=Path({str(root)!r})')
r=r.replace("def compile_expr(e):","def compile_expr(e):\n    e=re.sub(r\"[0-9]+'d([0-9]+)\",r'\\1',e)")
ns={};exec(r,ns)
code=ns['codes'](['mix_push_long','mix_push_loop','dout_mix_payload','dout_mix_pcu','dout_mix_pch','dout_mix_pcl','dout_mix_mode','mix_ret_long','mix_ret_marker','mix_ret_upper'])
fn=dict(code);scope=ns['scope'];m=ns['macros']
def ev(name,e):return eval(fn[name],scope,e)
def phase_push(origin,dest,sp0,sps0,mbase,pc):
    e=dict(mix_dest_long=dest,mixed_push=True,mixed_irq=False,mix_frame_push=True,
           adl_mode=origin,mix_push_phase=0 if origin and dest else 1)
    sp=sp0;sps=sps0;mem={};order=[]
    def push(long,val):
        nonlocal sp,sps
        if long:
            sp=(sp-1)&0xffffff;addr=sp
        else:
            sps=(sps-1)&0xffff;addr=mbase<<16|sps
        order.append((addr,val));mem[addr]=val
    # Initial SP-1 selection occurs before WR1A.
    e['state_reg']=m['sADR2']
    nxt=ev('mix_push_long',e)
    while True:
        e['state_reg']=m['sWR1A'];e['dout_mix_payload']=ev('dout_mix_payload',e)
        sel=[ev(x,e) for x in ('dout_mix_pcu','dout_mix_pch','dout_mix_pcl')]
        assert sum(sel)==1
        push(nxt,[(pc>>16)&255,(pc>>8)&255,pc&255][sel.index(True)])
        nxt=ev('mix_push_long',e)
        e['state_reg']=m['sWR1B']
        if not ev('mix_push_loop',e):break
        e['mix_push_phase']=(e['mix_push_phase']+1)&3
    e['state_reg']=m['sWR2A']
    e['mix_push_phase']=0 # phase cleared at final WR1B advance (N11d1)
    assert ev('mix_push_long',e)==dest
    assert ev('dout_mix_mode',e) and nxt
    push(nxt,2|origin)
    return sp,sps,mem,order
def pop_model(origin,dest,sp,sps,mbase,mem):
    e=dict(mixed_ret=True,imm_long=dest,mix_ret_seen=False,
           mix_ret_adl=False,mix_ret_upper_seen=False,state_reg=m['sRD1B'])
    def pop():
        nonlocal sp,sps
        if ev('mix_ret_long',e):a=sp;sp=(sp+1)&0xffffff
        else:a=mbase<<16|sps;sps=(sps+1)&0xffff
        return mem[a]
    assert ev('mix_ret_marker',e)
    marker=pop()
    e['mix_ret_seen']=True;e['mix_ret_adl']=bool(marker&1)
    pcu=mbase
    if ev('mix_ret_upper',e):
        pcu=pop();e['mix_ret_upper_seen']=True
    assert not ev('mix_ret_marker',e) and not ev('mix_ret_upper',e)
    pcl=pop();pch=pop()
    if dest and marker&1:pcu=pop()
    return sp,sps,(pcu<<16)|(pch<<8)|pcl,marker&1
n=0
# Boundaries of both stacks independently; keep banks separate during
# this model (overlapping physical stacks are a caller responsibility).
for origin,dest,bank,lo,sps,mbase,pcl in product(range(2),range(2),(0,3,255),
          (0,1,2,3,4,0x1234,0xfffc,0xfffe,0xffff),
          (0,1,2,0xf000,0xfffe,0xffff),(1,0x92),(0,0x1234,0xffff)):
    pc=((0x86 if origin else mbase)<<16)|pcl
    sp0=bank<<16|lo
    sp1,sps1,mem,order=phase_push(origin,dest,sp0,sps,mbase,pc)
    expected=[(True,(pc>>16)&255)] if origin and dest else []
    expected += [(bool(dest),(pc>>8)&255),(bool(dest),pc&255)]
    if origin and not dest:expected += [(True,(pc>>16)&255)]
    expected += [(True,2|origin)]
    a=sp0;b=sps;ref=[]
    for lng,val in expected:
        if lng:a=(a-1)&0xffffff;ref.append((a,val))
        else:b=(b-1)&0xffff;ref.append((mbase<<16|b,val))
    assert order==ref and sp1==a and sps1==b
    assert pop_model(origin,dest,sp1,sps1,mbase,mem)==(sp0,sps,pc,origin)
    n+=1
print(f'PASS extracted phase/stack-selection equations vs independent byte order and pointer model: {n:,} cases')
for phrase in (
 'else if (mix_call_commit) adl_mode <= mix_dest_long;',
 'if (stack_loop && !mix_frame_push) stack_third',
 'if (di_ctl[0] && !mix_ret_head)',
 'if (stack_use_long) begin',
 'if (((stack_ex || ctrl_ret) && stack_read_upper) || im2_vec_upper || mix_ret_upper)',
 '((mixed_push || mixed_ret) && !stack_use_long) ? mbase :',
 '(mixed_push && !mix_dest_long) ? mbase :'):
    assert phrase in dp,phrase
for phrase in ('mix_ret_head ? (mix_ret_restart ? `sADR2 : `sRD1A)',
 '(im2_vec_end || mix_ret_restart) ? `TRAN_RSTVAL',
 'mix_ret_restart ? `ADD_SP','ctrl_call && imm_long && !jp_third'):
    assert phrase in top,phrase
print('PASS control overrides: no new transaction on split header; reselect SP before ADR2; short CALL does not fetch an extra byte')
bat=(root/'tests/RUN11D.BAT').read_text().splitlines()
old=(root/'tests/RUN11C.BAT').read_text().splitlines()
assert bat==old+['ADL28C'] and len(set(bat))==39
assert all((root/'tests'/f'{name}.COM').exists() for name in bat+['ADL28V','ADL28S','ADL27V','ADL27B'])
print('PASS RUN11D = RUN11C + ADL28C (39); four separate IRQ tests')
print('LIMIT: static checks only; simulator, Gowin and real board not run.')
