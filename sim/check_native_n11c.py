#!/usr/bin/env python3
"""Static checks of actual N11c RTL wiring/tables and independent frame models."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
p=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
p=p.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
p=p.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(p,ns);t=ns['table']
def g(var,op,st,page):
    d=t(var,op,page)
    return d.get(st,d.get('default','?')).replace('`','')
# Verify the actual existing stack routes reused by the new loop.
for op in (0,0x47,0x76,0xc7,0xd7,0xff):
    for v,st,expect in (
      ('alua_sel','INTA','ALUA_M1'),('alub_sel','INTA','ALUB_SP'),
      ('aluop_sel','INTA','ALUOP_ADD'),
      ('state_nxt','WR1A','sWR1B'),('alua_sel','WR1A','ALUA_M1'),
      ('alub_sel','WR1A','ALUB_SP'),('aluop_sel','WR1A','ALUOP_ADD'),
      ('wr_addr','WR1B','WREG_SP'),('state_nxt','WR1B','sWR2A'),
      ('tran_sel','WR1B','TRAN_STK'),('do_ctl','WR1A','DO_MSB'),
      ('do_ctl','WR2A','DO_LSB'),('alua_sel','WR2A','ALUA_INT'),
      ('aluop_sel','WR2A','ALUOP_APAS'),('pc_sel','WR2B','PC_LD'),
      ('state_nxt','WR2B','sIF1A'),('tran_sel','WR2B','TRAN_IF')):
        assert g(v,op,st,1)==expect,(v,op,st,g(v,op,st,1))
for op in (0x45,0x4d):
    for v,st,expect in (
      ('add_sel','DEC2','ADD_SP'),('state_nxt','DEC2','sADR2'),
      ('state_nxt','ADR2','sRD1A'),('tran_sel','ADR2','TRAN_STK'),
      ('alua_sel','RD1A','ALUA_ONE'),('alub_sel','RD1A','ALUB_SP'),
      ('aluop_sel','RD1A','ALUOP_ADD'),('add_sel','RD1A','ADD_ALU'),
      ('wr_addr','RD1B','WREG_SP'),('tran_sel','RD1B','TRAN_STK'),
      ('di_ctl','RD1B','DI_DI0'),('state_nxt','RD1B','sRD2A'),
      ('alua_sel','RD2A','ALUA_ONE'),('alub_sel','RD2A','ALUB_SP'),
      ('aluop_sel','RD2A','ALUOP_ADD'),('wr_addr','RD2B','WREG_SP'),
      ('di_ctl','RD2B','DI_DI1'),('state_nxt','RD2B','sPCA'),
      ('pc_sel','PCA','PC_LD'),('state_nxt','PCA','sPCO')):
        assert g(v,op,st,8)==expect,(v,op,st,g(v,op,st,8))
print('PASS reused INTR write / ED45/4D read controls including SPL step, byte lanes and commit')
for phrase in (
 'if (mix_irq_accept) adl_mode <= 1\'b1;',
 'mix_irq_origin_adl <= adl_mode;',
 "mix_push_phase <= adl_mode ? 2'd0 : 2'd1;",
 "mix_push_phase <= mix_push_phase + 2'd1;",
 'assign stack_loop = mix_push_loop || (!stack_third &&',
 'if (stack_loop && !mix_frame_push) stack_third',
 "({8{dout_mix_mode}} & {6'b000000, !mixed_irq || !vector_int,",
 'mix_ret_adl <= data_in[0];',
 'mixed_ret && imm_long && mix_ret_adl',
 'else if (mix_ret_commit) adl_mode <= mix_ret_adl;',
 'if (di_ctl[0] && !mix_ret_head)',
 '({8{pc_bank_take[2] && mixed_ret && !mix_ret_adl}} & mbase)',
 'wire ctrl_im2 = adl_mode && page_is_intr && vector_int;'):
    assert phrase in dp,phrase
for phrase in ('mix_ret_head ? (mix_ret_restart ? `sADR2 : `sRD1A)','mix_ret_head || im2_push_end',
 'assign reti_nxt = reti_nxt_raw && !stack_loop;',
 'im2_push_start ? `sWR1A','im2_push_end ? `sADR1',
 'im2_vec_loop ? `sRD2A','im2_commit_pc ? `PC_LD',
 '.mix_ret_head(mix_ret_head)'):
    assert phrase in top,phrase
print('PASS N11c mode capture, loop, stack byte and PC bank connections')
# Independent byte/stack model; exercise full 16-bit SP range at two
# outer bank boundaries and one ordinary bank. Includes 24-bit wrap.
n=0
for origin,vector,bank,low in product(range(2),range(2),(0,3,255),range(65536)):
    sp0=(bank<<16)|low
    pc=0x91abfe if origin else 0x62abfe
    marker=((not vector)<<1)|origin
    phases=list(range(0 if origin else 1,3))
    bytes_out=[(pc>>(16-8*i))&255 for i in phases]+[marker]
    expected=[marker,0xfe,0xab]+([0x91] if origin else [])
    assert bytes_out[::-1]==expected
    sp=sp0;mem={}
    for b in bytes_out:
        sp=(sp-1)&0xffffff;mem[sp]=b
    assert sp==(sp0-len(expected))&0xffffff
    # Model RETI.LIL, bit0 determines byte count, and short origin
    # uses MBASE independently from the old ADL PC bank.
    mode=mem[sp]&1;sp=(sp+1)&0xffffff
    ret=0
    for i in range(2+mode):
        ret|=mem[sp]<<(8*i);sp=(sp+1)&0xffffff
    if not mode:ret|=0x620000
    assert ret==pc and sp==sp0
    n+=1
print(f'PASS independent push/pop frame model: {n:,} combinations; markers 00/01/02/03, 64KiB/16MiB wrap')
# No test changes; existing advance-test files are reused.
bat=(root/'tests/RUN11C.BAT').read_text().splitlines()
old=(root/'tests/RUN11B.BAT').read_text().splitlines()
assert bat==old+['ADL28R'] and len(set(bat))==38
assert all((root/'tests'/f'{name}.COM').exists() for name in bat+['ADL28V','ADL28S'])
print('PASS RUN11C = RUN11B + ADL28R (38); ADL28V/S separate')
print('LIMIT: static source checks and independent models only; no RTL execution or Gowin timing.')
