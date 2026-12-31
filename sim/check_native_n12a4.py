#!/usr/bin/env python3
"""N12a4 extracted RTL predicates, destination and binary audit; not HDL sim."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
d=(src/'datapath.v').read_text()
mac={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",(src/'defines.v').read_text())}
def exp(n,source=d):return re.search(r'\b'+re.escape(n)+r'\s*=\s*([^;]+);',source)[1].strip()
def code(n,source=d):
    s=exp(n,source)
    s=re.sub(r"`(\w+)",lambda m:str(mac[m[1]]),s)
    s=re.sub(r"(\d+)'([bh])([a-fA-F0-9]+)",lambda m:str(int(m[3],2 if m[2]=='b' else 16)),s)
    s=re.sub(r'(\w+)\[(\d+)(?::(\d+))?\]',lambda m:f'(({m[1]} >> {m[3] or m[2]}) & {(1<<(int(m[2])-int(m[3] or m[2])+1))-1})',s)
    s=re.sub(r'!(?!=)',' not ',s.replace('&&',' and ').replace('||',' or '))
    return compile(' '.join(s.split()),n,'eval')
names='ld_imm_opcode ld_imm24 ld_imm_zero ld_imm_dest ld_imm_sil3 imm3_kind upper_imm_wr upper_src_mem upper_src_arith'.split()
cs={n:code(n) for n in names}
def ev(n,e,cc=cs):return bool(eval(cc[n],{'__builtins__':{}},e))
assert 'width_diag' not in d
assert "op_ldimm_main <= (data_in == 8'h01 || data_in == 8'h11 || data_in == 8'h21 || data_in == 8'h31);" in d
assert "op_ldimm_index <= (data_in == 8'h21);" in d
assert exp('ld_imm_zero')=='data_long && !imm_long && ld_imm_opcode'
assert exp('ld_imm_sil3')=='!data_long && imm_long && ld_imm_opcode'
# Check exact old-mode-11 expressions against the current source when the
# baseline is available in the development workspace, not required for user.
baseline=root.parent/'native_N12a3a/fpga/Y80e_ADL/core_src/datapath.v'
if baseline.is_file():
    old=baseline.read_text()
    for name in names:
        assert exp(name,old).replace('width_diag_mode[0] && ','').replace('width_diag_mode[1] && ','')==exp(name)
    # Only three classes of change are permitted: removed diagnostic block,
    # removed two diagnostic gate terms/comment changes, and A-read branches.
    a=old.index('  // N12a3a diagnostic ONLY.')
    b=old.index('  wire ld_imm_opcode',a)
    a2=d.index('  // N12a4: production immediate LD.')
    b2=d.index('  wire ld_imm_opcode',a2)
    normalized=old[:a]+d[a2:b2]+old[b:]
    normalized=normalized.replace('  // Bit 0: the original N12a LIS upper-byte write, no extra fetch.','  // LIS: zero-extend the two-byte immediate into the long register.')
    normalized=normalized.replace('  // Bit 1: the original N12a SIL third operand fetch, no upper write.','  // SIL: consume the third immediate byte, write only the low word.')
    normalized=normalized.replace('width_diag_mode[0] && ','').replace('width_diag_mode[1] && ','')
    normalized=re.sub(r'^      else if \(width_diag_read && [!]?alt_af_reg\) [ma]_aa_reg <= width_diag_value;\n','',normalized,flags=re.M)
    if root.name=='native_N12a4':assert normalized==d
    print('PASS immediate-LD predicates vs N12a3a mode 11')
# Derive all opcode/page/width predicates and verify exclusion from other opcodes.
n=0
for pg,op,adl,px in product(range(16),range(256),range(2),(None,0x40,0x49,0x52,0x5b)):
    dl=bool(adl if px is None else px&8)
    il=bool(adl if px is None else px&16)
    e=dict(page_is_main=pg==0,ind_rr_index=pg in (4,5),op_ldimm_main=op in (1,17,33,49),op_ldimm_index=op==33,data_long=dl,imm_long=il)
    for key in names[:5]:e[key]=ev(key,e)
    target=(pg==0 and op in (1,17,33,49)) or (pg in (4,5) and op==33)
    assert e['ld_imm_opcode']==target
    assert e['ld_imm24']==bool(target and dl and il)
    assert e['ld_imm_zero']==bool(target and dl and not il)
    assert e['ld_imm_sil3']==bool(target and not dl and il)
    assert e['ld_imm_dest']==bool(target and dl)
    # Fully unprefixed Z80 execution cannot reach either special predicate.
    if not adl and px is None:assert not any(e[k] for k in names[1:5])
    n+=1
print(f'PASS all opcode/page/width combinations: {n:,}; unprefixed Z80 extension disabled')
# All old mode-11 write/fetch qualification including WAIT and phases.
n=0
for pg,op,dl,il,third,ld,wait,st,other in product((0,4,5,8),(0x01,0x11,0x21,0x31,0x22,0x6d),range(2),range(2),range(2),range(2),range(2),('sOF2B','sDEC2'),range(2)):
    e=dict(page_is_main=pg==0,ind_rr_index=pg in (4,5),op_ldimm_main=op in (1,17,33,49),op_ldimm_index=op==33,data_long=dl,imm_long=il,jp_third=third,ld_ctrl=ld,wait_st=wait,state_reg=mac[st],jp_abs=other,ctrl_call=0,abs_mem24=0,abs_rr_opcode=other,ind_rr_opcode=0,stack_pop=0,upper_src_lea=0,upper_src_ex=0)
    for key in names:e[key]=ev(key,e)
    target=(pg==0 and op in (1,17,33,49)) or (pg in (4,5) and op==33)
    native=target and dl and il;lis=target and dl and not il;sil=target and not dl and il
    assert e['imm3_kind']==bool((other and il) or native or sil)
    assert e['upper_imm_wr']==bool(ld and not wait and st=='sOF2B' and ((third and native) or lis))
    assert e['upper_src_mem']==bool(native or other)
    assert e['upper_src_arith']==bool(not(native or other or lis))
    n+=1
print(f'PASS extracted mode-11 fetch/upper-write/WAIT equations: {n:,} cases')
# Actual one-hot common destination selection for all 6 immediate LD regs,
# including no upper-write with a short result and SP's own write path.
destnames='imm_sp_opcode xfer_dd xfer_fd xfer_sp_req xfer_field_req xfer_normal xfer_base xfer_take_ind_pair xfer_take_ind_index xfer_take_field xfer_take_pair xfer_take_default'.split()
destnames += [f'rr_transfer_sel[{i}]' for i in range(6)]
dc={n:code(n) for n in destnames}
for reg,pg,op in ((0,0,1),(1,0,17),(2,0,33),(3,4,33),(4,5,33),(5,0,49)):
    for dl,il in product(range(2),repeat=2):
        e=dict(page_is_main=pg==0,page_is_dd=pg==4,page_is_fd=pg==5,page_is_ed=False,ind_rr_index=pg in (4,5),inst_reg=op,ld_imm_dest=bool(dl),abs_sp_opcode=False,stack_push=False,stack_pop=False,stack_af=False,ind_rr_opcode=False,ind_rr_to_iy=False)
        for key in destnames:e[key]=ev(key,e,dc)
        sel=[i for i in range(6) if e[f'rr_transfer_sel[{i}]']]
        if dl:assert sel==[reg],(reg,dl,il,sel)
assert "spl_reg[23:16] <= ld_imm_zero ? 8'h00 : data_in;" in d
assert 'wire upper_early_wr = upper_imm_wr || upper_mem_wr || stack_pop_upper_wr;' in d
assert '({5{upper_early_wr}} & rr_transfer_sel[4:0])' in d
print('PASS shared one-hot upper destination, all six registers and four widths; dedicated SPL path')
# Independent assembly and batch contents.
s=(root/'sim/check_native_n12.py').read_text()
ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
binary,labels=ns['assemble']('ADL31I.ASM')
assert binary==(root/'tests/ADL31I.COM').read_bytes() and len(binary)<0x8000
assert sum(k.startswith('ok_') and k.endswith('_LEN') for k in labels)==60
assert sum(k.startswith('fail_') and k.endswith('_LEN_OTHER') for k in labels)==60
assert bytes([0x3e,0xd4,0xed,0x6e,0xfe,0xd4]) in binary
assert b'ADL31I N12A4 START' in binary
assert 'fail_DIAG_PRESENT' in labels
for label,pc in labels.items():
    if label.startswith('fail_'):assert binary[pc-0x100]==0xfb
for reg in ('BC','DE','HL','IX','IY'):
    for o,px in product(('Z','A'),('DEF','SIS','LIS','SIL','LIL')):
        for byte in ('LO','HI','UP'):assert 'fail_'+reg+'_'+o+'_'+px+'_'+byte in labels
for o,px in product(('Z','A'),('DEF','SIS','LIS','SIL','LIL')):
    long=(o=='A' if px=='DEF' else px in ('LIS','LIL'))
    tag='fail_SP_'+o+'_'+px
    if long:assert tag+'_SPS_KEEP' in labels
    else:assert tag+'_SPL_KEEP_UP' in labels
print(f'PASS independent ADL31I assembly: {len(binary):,} bytes / 60 groups; upper preservation & other SP isolation')
p=root/'tests'
bat=(p/'RUN12A4.BAT').read_bytes()
assert bat==(p/'RUN12A2.BAT').read_bytes()+b'ADL31I\r\n'
assert len(bat.splitlines())==48
assert all((p/(x.decode()+'.COM')).is_file() for x in bat.splitlines())
print('PASS RUN12A4.BAT: 47 previous COM + production ADL31I = 48; no obsolete diagnostic COM')
print('LIMIT: source/equation/reference model and COM verification only; no compiled HDL/Gowin/board.')
