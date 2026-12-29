#!/usr/bin/env python3
"""Static IM0 checks, extracted RTL predicates and independent frame model.
Not compiled RTL simulation, Gowin synthesis or real hardware validation."""
from itertools import product
from pathlib import Path
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
ctrl=(src/'control.v').read_text()
defs=(src/'defines.v').read_text()
macros={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",defs)}
def compile_predicate(text,name):
    e=re.search(r'\b'+name+r'\s*=\s*([^;]+);',text)[1]
    e=re.sub(r"`(\w+)",lambda m:str(macros[m[1]]),e)
    e=re.sub(r"\d+'h([0-9a-fA-F]+)",lambda m:str(int(m[1],16)),e)
    e=e.replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'!(?!=)',' not ',e)
    return compile(e.strip(),name,'eval')
names=['im0_int','im0_opcode','im0_inject','im0_ack','im0_call','im0_rst','im0_dispatch','im0_fetch','im0_pc_prepare']
compiled=[(n,compile_predicate(dp if i<3 else top,n)) for i,n in enumerate(names)]
rst_ops={0xc7+i*8 for i in range(8)}
accepted=rst_ops|{0xcd}
n=0
for imd1,imd2,nmi,st,ld_ctrl,data_in in product(range(2),range(2),range(2),('sINTA','sINTB','sIF1B'),range(2),range(256)):
    e=dict(imd1_reg=imd1,imd2_reg=imd2,nmi_reg=nmi,state_reg=macros[st],ld_ctrl=ld_ctrl,data_in=data_in)
    for k,c in compiled:
        e[k]=bool(eval(c,{'__builtins__':{}},e))
    im0=not(imd1 or imd2 or nmi)
    ack=im0 and st=='sINTB'
    assert e['im0_int']==im0
    assert e['im0_opcode']==(data_in in accepted)
    assert e['im0_inject']==(ack and bool(ld_ctrl) and data_in in accepted)
    assert e['im0_ack']==ack
    assert e['im0_dispatch']==(ack and data_in in accepted)
    assert e['im0_fetch']==(ack and data_in not in rst_ops)
    assert e['im0_pc_prepare']==(im0 and st=='sINTA')
    n+=1
print(f'PASS extracted IM0 mode / ACK / opcode / CE predicates: {n:,} combinations')
for s in (
    'assign state_nxt = im0_ack ? (im0_dispatch ? `sDEC1 : `sIF1A) :',
    'assign tran_sel = im0_ack ? (im0_fetch ? `TRAN_IF : `TRAN_IDL) :',
    'assign add_sel = im0_pc_prepare ? `ADD_PC :',
    'assign wr_addr = im0_ack ? `WREG_NUL :',
    'assign alua_sel = im0_ack ? `ALUA_ONE :',
    'assign alub_sel = im0_ack ? `ALUB_PC :',
    'assign aluop_sel = im0_ack ? `ALUOP_ADD :',
    'assign ief_ctl = (im0_ack || im2_push_start) ? `IEF_0 :',
    'assign rreg_en = rreg_en_raw || im0_ack;',
):
    assert s in top,s
for s in (
    'if (im0_inject) im0_mixed <= madl_mode;',
    'else if (im0_inject && madl_mode) adl_mode <= 1\'b1;',
    'if (im0_inject && madl_mode && !adl_mode) begin',
    'if (cpu_ce && (ld_inst || im0_inject)) begin',
    'if (cpu_ce && (ld_page || im0_inject) && ld_ctrl) begin',
    'wire mixed_call = (prefix_valid || im0_mixed) && page_is_main && op_call;',
    'wire mixed_rst = (prefix_valid || im0_mixed) && page_is_main && op_rst;',
    'else if (im0_inject && madl_mode)\n        mix_irq_origin_adl <= adl_mode;',
    'mix_push_phase <= ((im0_mixed ? mix_irq_origin_adl : adl_mode) && mix_dest_long) ? 2\'d0 : 2\'d1;',
    '(mixed_irq || im0_mixed) ? mix_irq_origin_adl : adl_mode',
):
    assert s in dp,s
assert re.search(r'`INTA:\s+page_sel = `INTR_PG;\s+`DMA1:\s+page_sel = `DMA_PG;\s+default:\s+page_sel = `MAIN_PG;',ctrl)
print('PASS dispatch / existing MAIN page capture / no premature stack write / IEF / mode-marker wiring')
# Read original main-page instruction tables (same extractor as N11d1).
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
q=q.replace('def table(var,op):','def table(var,op,page=0):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
assert table('state_nxt',0xcd)['DEC1']=='`sOF1B'
assert table('pc_sel',0xcd)['DEC1']=='`PC_LD'
assert table('add_sel',0xcd)['DEC1']=='`ADD_PC'
assert table('alua_sel',0xcd)['DEC1']=='`ALUA_ONE'
assert table('alub_sel',0xcd)['DEC1']=='`ALUB_PC'
for op in rst_ops:
    assert table('state_nxt',op)['DEC1']=='`sADR2'
    assert table('alua_sel',op)['DEC1']=='`ALUA_M1'
    assert table('alub_sel',op)['DEC1']=='`ALUB_SP'
print('PASS existing MAIN CALL and 8 RST decode paths')
# Independent frame layout description vs existing phase contract.
n=0
for origin,madl,op,sp,base in product(range(2),range(2),range(256),(0x000000,0x000001,0x00ffff,0x010000,0x030001,0xffffff),(0,1,255)):
    long_entry=origin or madl
    width=24 if long_entry else 16
    mask=(1<<width)-1
    pc=(base<<16)|0x1234
    count=(3 if long_entry else 2) if op==0xcd else 0
    ret=(pc+count)&0xffffff if long_entry else (base<<16)|((pc+count)&0xffff)
    expected=list(ret.to_bytes(3,'little')[:3 if origin else 2])
    if madl:expected.insert(0,2|origin)
    if op not in accepted:expected=[]
    push=[]
    if op in accepted:
        phase=0 if origin else 1
        for lane in range(phase,3):
            push.append((ret>>(8*(2-lane)))&255)
        if madl:push.append(2|origin)
    assert list(reversed(push))==expected
    addresses=[(sp-i-1)&mask for i in range(len(push))]
    final=(sp-len(push))&mask
    assert addresses[::-1]==[(final+i)&mask for i in range(len(push))]
    assert (final+len(push))&mask==sp&mask
    if expected:
        frame=expected[1:] if madl else expected
        ret2=int.from_bytes(bytes(frame),'little')
        if not origin:ret2|=base<<16
        assert ret2==ret
    n+=1
print(f'PASS independent IM0 frame/stack boundary model: {n:,} combinations')
assert len((root/'tests/RUN11D1.BAT').read_bytes().splitlines())==40
com=(root/'tests/ADL29I.COM').read_bytes()
assert bytes.fromhex('f3ed563a9efc5701fffffb') in com
assert bytes.fromhex('f3ed463a9efc5701fffffb') in com
assert com.count(bytes.fromhex('f3ed56fb'))==4
print('PASS ADL29I binary mode switching/restore and 40 original COM entries')
print('LIMIT: static checks/independent model only; no compiled RTL, Gowin or hardware.')
