#!/usr/bin/env python3
"""Extracted RTL predicates and independent COM assembly, not HDL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
d=(src/'datapath.v').read_text()
mac={k:int(v,2) for k,v in re.findall(r"`define\s+(\w+)\s+\d+'b([01]+)",(src/'defines.v').read_text())}
def exp(n):return re.search(r'\b'+n+r'\s*=\s*([^;]+);',d)[1].strip()
def code(n):
    s=exp(n)
    s=re.sub(r"`(\w+)",lambda m:str(mac[m[1]]),s)
    s=re.sub(r"(\d+)'([bh])([a-fA-F0-9]+)",lambda m:str(int(m[3],2 if m[2]=='b' else 16)),s)
    s=re.sub(r'(\w+)\[(\d+)(?::(\d+))?\]',lambda m:f'(({m[1]} >> {m[3] or m[2]}) & {(1<<(int(m[2])-int(m[3] or m[2])+1))-1})',s)
    s=re.sub(r'!(?!=)',' not ',s.replace('&&',' and ').replace('||',' or '))
    return compile(' '.join(s.split()),n,'eval')
names='ld_imm_opcode ld_imm24 ld_imm_zero ld_imm_dest ld_imm_sil3 imm3_kind upper_imm_wr upper_src_mem upper_src_arith'.split()
cs={n:code(n) for n in names+['width_diag_end','width_diag_commit','width_diag_read','mb_commit']}
def ev(n,e):return bool(eval(cs[n],{'__builtins__':{}},e))
assert "op_ldimm_main <= (data_in == 8'h01 || data_in == 8'h11 || data_in == 8'h21 || data_in == 8'h31);" in d
assert "op_ldimm_index <= (data_in == 8'h21);" in d
n=0
for pg,op,dl,il,m,third,ld,wait,st,other in product((0,4,5,8),(0x01,0x11,0x21,0x31,0x22,0x6d),range(2),range(2),range(4),range(2),range(2),range(2),('sOF2B','sDEC2'),range(2)):
    e=dict(page_is_main=pg==0,ind_rr_index=pg in (4,5),op_ldimm_main=op in (1,17,33,49),op_ldimm_index=op==33,data_long=dl,imm_long=il,width_diag_mode=m,jp_third=third,ld_ctrl=ld,wait_st=wait,state_reg=mac[st],jp_abs=other,ctrl_call=0,abs_mem24=0,abs_rr_opcode=other,ind_rr_opcode=0,stack_pop=0,upper_src_lea=0,upper_src_ex=0)
    for key in names:e[key]=ev(key,e)
    target=(pg==0 and op in (1,17,33,49)) or (pg in (4,5) and op==33)
    native=target and dl and il
    lis=target and dl and not il and bool(m&1)
    sil=target and not dl and il and bool(m&2)
    assert e['ld_imm_opcode']==target
    assert e['ld_imm24']==bool(native)
    assert e['ld_imm_zero']==bool(lis)
    assert e['ld_imm_sil3']==bool(sil)
    assert e['ld_imm_dest']==bool(native or lis)
    assert e['imm3_kind']==bool((other and il) or native or sil)
    assert e['upper_imm_wr']==bool(ld and not wait and st=='sOF2B' and ((third and native) or lis))
    assert e['upper_src_mem']==bool(native or other)
    assert e['upper_src_arith']==bool(not(native or other or lis))
    n+=1
print(f'PASS extracted N12a3a immediate select/fetch/write equations: {n:,} combinations, all 4 diagnostic modes')
n=0
for a,op,adl,pfx,ed,ld,wait,st,ce in product(range(256),(0x6d,0x6e,0x45),range(2),range(2),range(2),range(2),range(2),('sDEC2','sIF1B'),range(2)):
    e=dict(aa_reg_out=a,inst_reg=op,adl_mode=adl,prefix_valid=pfx,page_is_ed=ed,ld_ctrl=ld,wait_st=wait,state_reg=mac[st],cpu_ce=ce)
    e['width_diag_end']=ev('width_diag_end',e)
    got=bool(ce and ev('width_diag_commit',e))
    read=bool(ce and ev('width_diag_read',e))
    done=bool(not adl and not pfx and ed and ld and st=='sIF1B' and ce)
    assert got==bool(done and op==0x6d and 0xd0<=a<=0xd3)
    assert read==bool(done and op==0x6e and a==0xd4)
    assert not(got and read)
    assert not((got or read) and ev('mb_commit',e))
    n+=1
for phrase in ("if (!resetb) width_diag_mode <= 2'b00;",
               'else if (cpu_ce && width_diag_commit) width_diag_mode <= aa_reg_out[1:0];',
               "wire [7:0] width_diag_value = {6'b101001, width_diag_mode};",
               'else if (width_diag_read && !alt_af_reg) m_aa_reg <= width_diag_value;',
               'else if (width_diag_read && alt_af_reg) a_aa_reg <= width_diag_value;',
               'wire xfer_sp_req = abs_sp_opcode || (imm_sp_opcode && ld_imm_dest);',
               'wire xfer_field_req = (page_is_ed) || stack_push || stack_pop || ld_imm_dest;',
               "spl_reg[23:16] <= ld_imm_zero ? 8'h00 : data_in;"):
    assert phrase in d
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})")
ns={};exec(q,ns);table=ns['table']
for op in (0x6d,0x6e):
    assert table('state_nxt',op)['DEC2']=='`sIF1B'
    assert table('state_nxt',op)['IF1B']=='`sDEC1'
    assert table('wr_addr',op)['IF1B']=='`WREG_NUL'
    assert table('ld_wait',op)['DEC2']=="1'b1"
    assert table('ld_wait',op).get('IF1B',table('ld_wait',op)['default'])=="1'b0"
    assert table('ld_page',op)['DEC2']=="1'b0"
    assert table('ld_page',op).get('IF1B',table('ld_page',op)['default'])=="1'b0"
    assert table('ld_inst',op)['IF1B']=="1'b1"
print(f'PASS key/readback and MBASE exclusion: {n:,} combinations; ED6D/6E actual CONTROL')
# Machine-level phase model: DEC2 stalls for k CE pulses, then releases
# with wait_st=1 if k>0. IF1B always advances. Confirm original predicate
# would miss the release while new set/read happens exactly once.
n=0
for mode,requested,stall,ce_gap,alt in product(range(4),range(4),range(8),range(1,5),range(2)):
    current=mode
    regs=[0,0]
    regs[alt]=0xd0|requested
    old_commits=new_commits=0
    wait=0
    for remaining in range(stall,-1,-1):
        ld=remaining==0
        e=dict(aa_reg_out=regs[alt],inst_reg=0x6d,adl_mode=0,prefix_valid=0,page_is_ed=1,ld_ctrl=ld,wait_st=wait,state_reg=mac['sDEC2'])
        e['width_diag_end']=ev('width_diag_end',e)
        old_commits+=int(ld and not wait)
        new_commits+=int(ev('width_diag_commit',e))
        wait=int(not ld)
    e.update(state_reg=mac['sIF1B'],ld_ctrl=1,wait_st=wait)
    e['width_diag_end']=ev('width_diag_end',e)
    # CE gaps do not commit: only current instruction's accepted edge.
    for ce in [0]*ce_gap+[1]:
        if ce and ev('width_diag_commit',e):
            current=regs[alt]&3;new_commits+=1
    assert old_commits==int(stall==0) and new_commits==1 and current==requested
    before_other=regs[1-alt]
    regs[alt]=0xd4
    e.update(aa_reg_out=0xd4,inst_reg=0x6e)
    e['width_diag_end']=ev('width_diag_end',e)
    if ev('width_diag_read',e):regs[alt]=0xa4|current
    assert regs[alt]==0xa4|requested and regs[1-alt]==before_other
    n+=1
print(f'PASS machine WAIT/CE stage and readback reference model: {n:,} cases; old DEC2 guard misses release if stalled')
s=(root/'sim/check_native_n12.py').read_text()
ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
for name,mode,count in [('ADL31L',1,32),('ADL31S',2,32),('ADL31B',3,68)]:
    binary,labels=ns['assemble'](name+'.ASM')
    assert binary==(root/'tests'/f'{name}.COM').read_bytes()
    assert len(binary)<0x8000
    key=lambda m:bytes([0xf3,0x3e,0xd0|m,0xed,0x6d])
    assert binary.count(key(mode))==1
    assert sum(k.startswith('ok_') and k.endswith('_LEN') for k in labels)==count
    assert sum(k.startswith('fail_') and k.endswith('_LEN_OTHER') for k in labels)==count
    assert binary.count(bytes([0x3e,0xd4,0xed,0x6e,0xfe,0xd4]))==4
    for tag in ('MODE_OFF','MODE_SET','MODE_CLEAR','MODE_END'):
        assert 'fail_'+tag+'_NO_READ' in labels
        assert 'fail_'+tag+'_WRONG_MODE' in labels
    assert (name+' N12A3A START').encode() in binary
    for label,pc in labels.items():
        if label.startswith('fail_'):assert binary[pc-0x100:pc-0x100+6]==key(0)+b'\xfb'
    assert key(0)+b'\xfb' in binary
    print(f'PASS independent assembly and diagnostic switch/clear {name}: {len(binary)} bytes / {count} groups')
p=root/'tests'
bat=(p/'RUN12D.BAT').read_bytes()
assert bat==(p/'RUN12A2.BAT').read_bytes()+b'ADL31L\r\nADL31S\r\nADL31B\r\n'
assert len(bat.splitlines())==50
assert all((p/(x.decode()+'.COM')).is_file() for x in bat.splitlines())
print('PASS RUN12D.BAT: 47 previous COM + 3 diagnostic COM = 50')
print('LIMIT: source predicates, control table, and assembled bytes; no compiled HDL or board.')
