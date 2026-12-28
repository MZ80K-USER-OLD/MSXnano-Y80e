#!/usr/bin/env python3
"""Source and binary model checks, not RTL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
def eq(s,n):
    return ' '.join(re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',s)[1].split())
def expression(s):
    s=s.replace('&&',' and ').replace('||',' or ')
    s=re.sub(r'!(?!=)',' not ',s)
    s=re.sub(r"\d+'h([0-9a-f]+)",lambda m:str(int(m[1],16)),s)
    s=s.replace('`INTR_PG','1')
    return compile(' '.join(s.split()),'<rtl equation>','eval')
assert "op_iret <= ((data_in & 8'hf7) == 8'h45);" in dp
assert "page_is_intr    <= (page_sel == `INTR_PG);" in dp
assert "op_iret <= 1'b0;" in dp and "page_is_intr    <= 1'b0;" in dp
ci=expression(eq(dp,'ctrl_irq'))
cr=expression(eq(dp,'ctrl_iret'))
ct=expression(eq(dp,'ctrl_ret'))
n=0
for page,op,adl,madl,prefix,nmi,im1,im2 in product(range(16),range(256),range(2),range(2),range(2),range(2),range(2),range(2)):
    # Only reachable mode encode; even if both IM flags are high, the
    # vector path is still excluded unless NMI overrides it.
    e=dict(page_reg=page,inst_reg=op,adl_mode=adl,madl_mode=madl,prefix_valid=prefix,
           vector_int=bool(im2 and not nmi),nmi_reg=nmi,imd1_reg=im1,
           native_ctrl=bool(adl and not prefix),page_is_ed=page==8,page_is_main=page==0,
           op_ret=(op==0xc9 or op&0xc7==0xc0),
           page_is_intr=(page==1),op_iret=(op&0xf7==0x45))
    irq=bool(eval(ci,{'__builtins__':{}},e));iret=bool(eval(cr,{'__builtins__':{}},e))
    assert irq==bool(adl and not madl and page==1 and (nmi or (im1 and not im2)))
    assert iret==bool(adl and not prefix and not madl and page==8 and op in (0x45,0x4d))
    e['ctrl_iret']=iret
    assert bool(eval(ct,{'__builtins__':{}},e))==bool((adl and not prefix and page==0 and e['op_ret']) or iret)
    assert not (irq and iret)
    if not adl:assert not (irq or iret)
    n+=1
print(f'PASS native IRQ/IRET decode, legacy mode isolated: {n:,} combinations')
assert '(ctrl_irq && stack_wr1b)' in eq(dp,'stack_loop')
assert '(ctrl_iret && stack_rd2b)' in eq(dp,'stack_loop')
assert eq(dp,'ctrl_target')=='(ctrl_push || ctrl_irq) && state_reg == `sWR2B'
assert eq(dp,'ctrl_target_bank')=="(ctrl_rst || ctrl_irq) ? 8'h00 : jp_upper"
assert eq(dp,'dout_req_pc')=='(ctrl_push || ctrl_irq) && !stack_third && state_reg == `sWR1A'
assert '(ctrl_irq && state_reg == `sINTB)' in eq(dp,'stack_push_addr')
assert 'if ((stack_ex || ctrl_ret) && stack_read_upper) stack_ex_upper <= data_in;' in dp
assert '!stack_read_upper) din1_reg <= data_in;' in dp
assert '(ctrl_call || ctrl_rst || ctrl_irq)) ? `ALUB_PCH : alub_sel_raw;' in top
assert '(stack_pop && stack_loop)' in eq(dp,'stack_plus1_addr')
assert 'stack_loop ? ((state_reg == `sWR1B) ? `sWR1A :' in top
assert '(state_reg == `sRD2B) ? `sRD2A : `sWR2A)' in top
assert 'stack_loop) ? `TRAN_MEM' in top
# Inspect actual unchanged CONTROL tables, allowing page override.
prefix=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
prefix=prefix.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
prefix=prefix.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(prefix,ns);table=ns['table']
def g(v,op,st,page):
    t=table(v,op,page)
    return t.get(st,t.get('default','?')).replace('`','')
for op in range(256): # INTR page must not depend on previous instruction
    assert g('state_nxt',op,'INTB',1)=='(vector_int) ? sADR1 : sWR1A'
    assert g('tran_sel',op,'INTB',1)=='(vector_int) ? TRAN_IDL : TRAN_MEM'
    assert g('wr_addr',op,'INTB',1)=='(vector_int) ? WREG_TMP : WREG_SP'
    assert [g(v,op,'INTA',1) for v in ('alua_sel','alub_sel','aluop_sel')]==['ALUA_M1','ALUB_SP','ALUOP_ADD']
    assert [g(v,op,'WR1A',1) for v in ('alua_sel','alub_sel','aluop_sel','do_ctl')]==['ALUA_M1','ALUB_SP','ALUOP_ADD','DO_MSB']
    assert [g(v,op,'WR1B',1) for v in ('wr_addr','tran_sel','state_nxt')]==['WREG_SP','TRAN_STK','sWR2A']
    assert [g(v,op,'WR2A',1) for v in ('alua_sel','aluop_sel','do_ctl')]==['ALUA_INT','ALUOP_APAS','DO_LSB']
    assert [g(v,op,'WR2B',1) for v in ('pc_sel','tran_sel','state_nxt')]==['PC_LD','TRAN_IF','sIF1A']
for op in (0x45,0x4d):
    assert [g(v,op,'DEC2',8) for v in ('state_nxt','add_sel')]==['sADR2','ADD_SP']
    assert [g(v,op,'RD1B',8) for v in ('wr_addr','di_ctl','state_nxt')]==['WREG_SP','DI_DI0','sRD2A']
    assert [g(v,op,'RD2A',8) for v in ('alua_sel','alub_sel','aluop_sel')]==['ALUA_ONE','ALUB_SP','ALUOP_ADD']
    assert [g(v,op,'RD2B',8) for v in ('wr_addr','di_ctl','state_nxt')]==['WREG_SP','DI_DI1','sPCA']
    assert g('pc_sel',op,'PCA',8)=='PC_LD'
print('PASS INTR table for all 256 latched opcode values; RETI / RETN third-byte route')
# Independently model the exact low word carry rule in SPL at each
# byte, and the upper/lower write order from the three stack states.
def step(sp,delta):
    low=sp&65535;bank=sp>>16
    carry=(low==65535 if delta>0 else low==0)
    return (((bank+delta*carry)&255)<<16)|((low+delta)&65535)
n=0
for bank,lo in product(range(256),[0,1,2,3,0x7fff,0xfffd,0xfffe,0xffff]):
    for pc in (0,1,0x123456,0x01ffff,0x020000,0xffffff):
        sp=bank<<16|lo;initial=sp;mem={}
        for lane in (2,1,0):
            sp=step(sp,-1)
            mem[sp]=(pc>>(8*lane))&255
        assert sp==(initial-3)&0xffffff
        for lane in (0,1,2):
            assert mem[(sp+lane)&0xffffff]==(pc>>(8*lane))&255
        ret=0
        for lane in (0,1,2):
            ret|=mem[sp]<<(8*lane);sp=step(sp,1)
        assert ret==pc and sp==initial
        n+=1
print(f'PASS PC frame byte order / SPL 24-bit boundary model: {n:,} cases')
# COM independent assembler for the db/dw source (no external assembler).
asm=(root/'tests/SOURCE/ADL26R.ASM').read_text()
labels={};records=[];pc=0x100
for line in asm.splitlines():
    line=line.split(';',1)[0].strip()
    if not line or line.lower().startswith('org '):continue
    if line.endswith(':'):
        assert line[:-1] not in labels
        labels[line[:-1]]=pc;continue
    op,values=line.split(None,1);assert op.lower() in ('db','dw')
    for val in values.split(','):
        records.append((op.lower(),val.strip()));pc+=1 if op.lower()=='db' else 2
out=bytearray()
for op,val in records:
    if val.lower().endswith('h') and re.fullmatch(r'[0-9a-fA-F]+[hH]',val):
        v=int(val[:-1],16)
    else:
        m=re.fullmatch(r'([\w]+)([+-]\d+)?',val);assert m,val
        v=labels[m[1]]+int(m[2] or 0)
    out.extend(v.to_bytes(1 if op=='db' else 2,'little'))
assert out==(root/'tests/ADL26R.COM').read_bytes()
for tag in ('RETI','RETN'):
    off=labels['stub_'+tag]-0x100
    assert out[off:off+4]==bytes([0x3e,0xe1,0x40,0xc3])
    assert int.from_bytes(out[off+4:off+6],'little')==labels['arrive_'+tag]
bat=(root/'tests/RUNNOW.BAT').read_text().splitlines()
assert len(bat)==len(set(bat))==36 and bat[-1]=='ADL26R'
assert all((root/'tests'/f'{p}.COM').is_file() for p in bat)
print('PASS ADL26R source/binary match, landing stubs and 36 unique COM entries')
print('LIMIT: static source and arithmetic model only. RTL benches and Gowin/hardware unexecuted.')
