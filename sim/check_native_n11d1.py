#!/usr/bin/env python3
"""Check actual decode, extracted MLT operand, and reachable push-phase model.
Not a Verilog simulation, synthesis, or timing report."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
rtl=(src/'datapath.v').read_text()
defs=(src/'defines.v').read_text()
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
q=q.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
names=['BC','DE','HL','SP']
for op,name in zip((0x4c,0x5c,0x6c,0x7c),names):
    assert table('aluop_sel',op)['DEC2']=='`ALUOP_MLT'
    assert table('alub_sel',op)['DEC2']=='`ALUB_'+name
    assert table('state_nxt',op)['DEC2']=='`sIF1B'
    print(f'PASS ED{op:02X}: registered ALUB_{name}, MLT -> IF1B')
# Verify decode is unique so no other unit consumes the new DSP operand.
control=(src/'control.v').read_text()
assert len(re.findall(r'aluop_sel\s*=\s*`ALUOP_MLT\s*;',control))==1
assert "12'b1xxx01xx1100: aluop_sel = `ALUOP_MLT;" in control
assert "assign data_long = prefix_valid ? prefix_data_long : adl_mode;" in rtl
assert "prefix_data_long <= inst_reg[3];" in rtl
# Compile actual equations using the existing restricted binary expression evaluator.
r=(root/'sim/check_native_n7c1.py').read_text().split('flags=')[0]
r=r.replace('root=Path(__file__).resolve().parents[1]',f'root=Path({str(root)!r})')
r=r.replace('def expr(n):',"""macros.update({k:int(v) for k,v in re.findall(r"`define\\s+(AB_\\w+)\\s+(\\d+)\\s",defs)})
def expr(n):""")
r=r.replace('def compile_expr(e):',"""def compile_expr(e):
    e=e.replace('{16{','{8{')
    e=re.sub(r"`(\\w+)",lambda m:str(macros[m[1]]),e)
    e=re.sub(r"[0-9]+'d([0-9]+)",r"\\1",e)""")
ns={};exec(r,ns)
code=dict(ns['codes'](['mlt_operand','mult_out','mix_push_long','mix_push_loop']))
scope=ns['scope'];m=ns['macros']
def ev(k,e):return eval(code[k],scope,e)
assert not any(x in ns['expr']('mlt_operand') for x in ('state_reg','stack_use_long','sp_active','alub_in','mixed_push','mixed_ret'))
assert ns['expr']('mult_out')=='mlt_operand[15:8] * mlt_operand[7:0]'
for n in names:
    v=int(re.search(r'`define\s+ALUB_'+n+r"\s+13'h([0-9a-fA-F]+)",defs)[1],16)
    assert v==1<<m['AB_'+n] # AB_SHR and all unrelated bits zero.
# 4 register sources, two stack widths, all 16-bit multiplicands.
n=0
for name,lng in product(names,range(2)):
    for v in range(65536):
        e=dict(alub_reg=1<<m['AB_'+name],data_long=lng,
               bc_reg_out=v^0xdead,de_reg_out=v^0xbeef,hl_reg_out=v^0x1234,
               sp_reg=v^0xa5a5,spl_reg=0xa50000|(v^0x5a5a))
        key={'BC':'bc_reg_out','DE':'de_reg_out','HL':'hl_reg_out',
             'SP':'spl_reg' if lng else 'sp_reg'}[name]
        e[key]=v|(0xab0000 if key=='spl_reg' else 0)
        e['mlt_operand']=ev('mlt_operand',e)
        assert e['mlt_operand']==v
        assert ev('mult_out',e)==(v>>8)*(v&255)
        n+=1
print(f'PASS extracted MLT operand/product: {n:,} cases')
# Prefix width examples: data width, not address/PC width, selects SP.
for origin,pre in product(range(2),(None,0x40,0x49,0x52,0x5b)):
    lng=origin if pre is None else bool(pre&8)
    e=dict(alub_reg=1<<m['AB_SP'],data_long=lng,
           bc_reg_out=0xbbbb,de_reg_out=0xdddd,hl_reg_out=0xeeee,
           sp_reg=0x12fe,spl_reg=0x0365a7)
    assert ev('mlt_operand',e)==(0x65a7 if lng else 0x12fe)
print('PASS MLT SP: 10 mode/prefix cases')
# Phase invariant: old state-qualified select and new registered phase
# agree through all legal frame paths, final advance and CE/WAIT hold.
assert "else if (mix_push_loop) mix_push_phase <= mix_push_phase + 2'd1;\n      else if (mix_frame_push && state_reg == `sWR1B)\n        mix_push_phase <= 2'd0;" in rtl
assert "end else if (cpu_ce && ld_ctrl) begin\n      if (mix_irq_accept)" in rtl
steps=0
for origin,dest,irq in product(range(2),range(2),range(2)):
    if irq and not dest:continue # MADL IRQ uses long stack
    old=new=0 if origin and dest else 1
    e=dict(mix_dest_long=dest,mixed_push=not irq,mixed_irq=bool(irq),
           mix_frame_push=True,adl_mode=origin)
    def compare(st):
        global steps
        e.update(state_reg=m[st],mix_push_phase=new)
        old_sel=bool(dest or (st in ('sWR1A','sWR1B') and old>=2))
        assert bool(ev('mix_push_long',e))==old_sel
        assert new<2 or st in ('sWR1A','sWR1B')
        steps+=1
    compare('sADR2' if not irq else 'sINTB')
    while True:
        for st in ('sWR1A','sWR1B'):
            for hold in range(4):compare(st) # CE or ld_ctrl low: no update
        loop=ev('mix_push_loop',e)
        assert new==old
        if not loop:
            new=0
            break
        old=(old+1)&3;new=(new+1)&3
    for st in ('sWR2A','sWR2B','sIF1A','sIF1B','sDEC1','sDEC2'):
        compare(st)
print(f'PASS phase clear/hold and original SP selector: {steps:,} reachable steps')
# No change in tests already approved in N11d.
old=(root/'tests/RUN11D.BAT').read_bytes()
new=(root/'tests/RUN11D1.BAT').read_bytes()
assert new==old+b'ADL18S\r\n'
assert len(new.splitlines())==40 and len(set(new.splitlines()))==40
assert all((root/'tests'/(x.decode()+'.COM')).exists() for x in new.splitlines())
print('PASS RUN11D1: 39 previous COMs plus ADL18S = 40; IRQ tests remain separate')
print('LIMIT: extracted expressions and phase model only; HDL simulation, Gowin and board not run.')
