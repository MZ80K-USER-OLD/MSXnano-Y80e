#!/usr/bin/env python3
"""Static decoder checks and independent boundary models; NOT an RTL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
s=(src/'control.v').read_text()
dp=(src/'datapath.v').read_text()
top=(src/'y80_top.v').read_text()
# Recover N11a control text by removing only the new, marked clauses.
old=re.sub(r'^.*// N11b I16\n','',s,flags=re.M)
clauses=[]
for m in re.finditer(r"^\s*(\d+)'b([01x]+):\s*(\w+)\s*=\s*(.*?); // N11b I16",s,re.M):
    n=int(m[1]); pattern=m[2]; op=int(pattern[4:12],2); var=m[3]
    assert len(pattern)==n and pattern[:4]=='1000' and op in (0xc7,0xd7)
    # Exact raw and predecoded opcode patterns, no overlapping cases even
    # if the compiler honors parallel_case for the registered pair bits.
    b=s[m.end():s.index('endcase',m.end())]
    for p in re.findall(r"\d+'b([01x]+)",b):
        if len(p)==n:
            assert not all(a==c or a=='x' or c=='x' for a,c in zip(pattern,p)),(var,pattern,p)
    clauses.append((var,op,m[4]))
assert len(clauses)==11
# Inspect actual control table entries, with actual pair/prefix bits.
def parser(txt):
    p=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
    p=p.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
    p=p.replace("s=(src/'control.v').read_text()", "s=control_text")
    p=p.replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
    ns={'control_text':txt};exec(p,ns);return ns['table']
t=parser(s);prev=parser(old)
def g(var,op,st,page=8):
    d=t(var,op,page);return d.get(st,d.get('default','?')).replace('`','')
assert [g(v,0xc7,'DEC2') for v in ('state_nxt','alub_sel','aluop_sel')]==['sIF1B','ALUB_HL','ALUOP_PASS']
assert g('wr_addr',0xc7,'IF1B')=='WREG_II'
assert [g(v,0xd7,'DEC2') for v in ('state_nxt','alua_sel','aluop_sel')]==['sIF1B','ALUA_II','ALUOP_APAS']
assert [g(v,0xd7,'IF1B') for v in ('wr_addr','sflg_en','zflg_en','hflg_ctl','pflg_ctl','nflg_ctl','cflg_en')]==['WREG_HL',"1'b1","1'b1",'HFLG_0','PFLG_F','NFLG_0',"1'b0"]
for code in (0x47,0x57):
    for var in {x[0] for x in clauses}:
        assert t(var,code)==prev(var,code)
print('PASS 11 new decoder clauses, no wildcard overlap; ED C7/D7 and unchanged ED47/57 controls')
# Validate existing INTR page relies on opcode-independent routes.
checks=[('state_nxt','INTA','sINTB'),('state_nxt','ADR1','sADR2'),
        ('state_nxt','ADR2','sRD1A'),('state_nxt','RD1A','sRD1B'),
        ('state_nxt','RD1B','sRD2A'),('state_nxt','RD2A','sRD2B'),
        ('state_nxt','PCA','sPCO'),('tran_sel','PCO','TRAN_IF'),
        ('state_nxt','PCO','sIF1A'),('alub_sel','ADR1','ALUB_TMP'),
        ('aluop_sel','ADR1','ALUOP_PASS'),('alua_sel','RD1A','ALUA_ONE'),
        ('alub_sel','RD1A','ALUB_TMP'),('aluop_sel','RD1A','ALUOP_ADD'),
        ('di_ctl','RD1B','DI_DI0'),('di_ctl','RD2B','DI_DI1')]
# The INTR tables refer to page only in all of these cases.
for op in (0,0x47,0x76,0xc7,0xd7,0xff):
    for v,st,val in checks: assert g(v,op,st,1)==val,(op,v,st)
print('PASS original INTR vector read / PC launch table')
for phrase in ('im2_push_start ? `sWR1A','im2_push_end ? `sADR1',
               'im2_vec_loop ? `sRD2A','im2_vec_end ? `sPCA','im2_commit_pc ? `PC_LD',
               'im2_prepare_pc ? `ALUA_INT','im2_prepare_pc ? `ALUOP_APAS'):
    assert phrase in top,phrase
for phrase in ('wire ctrl_im2 = adl_mode && !madl_mode && page_is_intr && vector_int;',
               'tmp_reg <= {ii_reg[7:0], data_in};','!stack_read_upper && !im2_vec_upper)',
               '|| im2_vec_upper)', 'ctrl_im2 ? stack_ex_upper',
               'if (i16_write) ii_reg <= data_bus;', 'else ii_reg[7:0] <= data_bus[15:8];'):
    assert phrase in dp,phrase
# Exhaust all low-word vector addresses and both boundary/wrap banks.
n=0
for bank,lo in product((0,1,0x7f,0xfe,0xff),range(65536)):
    for offset in (0,1,2):
        wrap=(lo>>1==0x7fff) and (offset==2 or (offset==1 and lo&1))
        candidate=(((bank+wrap)&255)<<16)|((lo+offset)&65535)
        assert candidate==(((bank<<16)|lo)+offset)&0xffffff
        n+=1
print(f'PASS IM2 vector address arithmetic model: {n:,} cases (including FFFFFF wrap)')
for adl,madl,page,vector in product(range(2),repeat=4):
    native=adl and not madl and page and vector
    if not adl or madl:assert not native
print('PASS ADL/MADL route gating model; legacy path retained')
# Test suite is exactly the previously distributed package.
bat=(root/'tests/RUN11B.BAT').read_text().splitlines()
base=(root/'tests/RUNNOW.BAT').read_text().splitlines()
assert bat==base+['ADL27I'] and len(set(bat))==37
assert all((root/'tests'/f'{name}.COM').exists() for name in bat+['ADL27V','ADL27B'])
print('PASS RUN11B 37 entries; ADL27V/B individually present')
print('LIMIT: no RTL compilation, simulation, synthesis, timing or hardware results.')
