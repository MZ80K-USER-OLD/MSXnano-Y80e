#!/usr/bin/env python3
"""N12b source/control table and cycle reference checks; no HDL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
src=root/'fpga/Y80e_ADL/core_src'
d=(src/'datapath.v').read_text();t=(src/'y80_top.v').read_text()
m=(src/'machine.v').read_text();x=(src/'extint.v').read_text()
def exp(s,n):return re.search(r'\b'+n+r'\s*=\s*([^;]+);',s)[1].strip()
def code(s,n):
    e=exp(s,n).replace('&&',' and ').replace('||',' or ')
    e=re.sub(r'!(?!=)',' not ',e)
    e=re.sub(r'`sDEC2','DEC2',e)
    return compile(' '.join(e.split()),n,'eval')
def ev(c,e):return bool(eval(c,{'__builtins__':{}},e))
di,ii=code(t,'boundary_dmar'),code(t,'boundary_intr')
ed,mb=code(d,'ed_ctrl_commit'),code(d,'mb_commit')
# Wiring: exactly all request consumers are masked, the producer and
# latch updates themselves are unchanged.
assert t.count('.dmar_reg(boundary_dmar)')==3
assert t.count('.intr_reg(boundary_intr)')==2
assert t.count('.dmar_reg(dmar_reg)')==1 and t.count('.intr_reg(intr_reg)')==1
for module in ('EXTINT','MACHINE','CONTROL'):
    body=t[t.index(module+' '):].split(');',1)[0]
    assert '.dmar_reg(boundary_dmar)' in body
    if module!='EXTINT':assert '.intr_reg(boundary_intr)' in body
assert '.dmar_reg(dmar_reg)' in t[t.index('datapath DATAPATH'):]
assert '.intr_reg(intr_reg)' in t[t.index('datapath DATAPATH'):]
for phrase in (
    'prefix_pending <= width_opcode;',
    'if (!prefix_pending) prefix_valid <= 1\'b0;',
    'prefix_pending <= 1\'b0;',
    'if (ld_dmar) dmar_reg <= valid_dma;',
    'if (ld_intr) intr_reg <= !valid_dma && (valid_nmi || (ief1_reg && valid_int));',
    'rreg_en && (!dmar_reg || prefix_pending) && !wait_st',
    'if (ed_ctrl_commit) begin',
    "if (inst_reg == 8'h7d) madl_mode <= 1'b1;",
    "if (inst_reg == 8'h7e) madl_mode <= 1'b0;",
    "wire mb_write = mb_commit && (inst_reg == 8'h6d);",
    "wire mb_read  = mb_commit && (inst_reg == 8'h6e);",
):assert phrase in d,phrase
assert 'assign ld_ctrl = !ld_wait || !wait_req;' in m
assert 'wait_st   <= !ld_ctrl;' in m
assert '(ld_inta && dmar_reg) ? `sDMA1' in m and '(ld_inta && intr_reg) ? `sINTA' in m
assert 'dma_ack      <= ld_dmaa && dmar_reg;' in x
assert 't1           <= |tran_sel && !(halt_nxt || dmar_reg);' in x
# Read actual CONTROL decode for the four prefix opcodes and four ED
# control operations, including old arbitration and WAIT constraints.
q=(root/'sim/check_native_n10b_blockio.py').read_text().split('from itertools import product')[0]
q=q.replace("root=Path(__file__).resolve().parents[1]",f"root=Path({str(root)!r})").replace('def table(var,op):','def table(var,op,page=8):').replace("'page_reg':(8,4)","'page_reg':(page,4)")
ns={};exec(q,ns);table=ns['table']
for op in (0x40,0x49,0x52,0x5b):
    def get(v,st):return table(v,op,0).get(st,table(v,op,0).get('default'))
    assert get('state_nxt','DEC1')=='`sIF1B'
    assert get('state_nxt','IF1B')=='`sDEC1'
    assert get('ld_inta','IF1B')=="1'b1"
    assert get('ld_dmaa','IF1B')=="1'b1"
    assert get('ld_inst','IF1B')=="1'b1"
    assert ' '.join(get('tran_sel','IF1B').split())=='(dmar_reg) ? `TRAN_IDL : (intr_reg) ? `TRAN_IAK : `TRAN_IF'
    assert get('output_inh','IF1B')=='dmar_reg'
    assert get('ld_wait','IF1B')=="1'b0"
for op in (0x6d,0x6e,0x7d,0x7e):
    for v,expected in (('state_nxt','`sIF1B'),('ld_wait',"1'b1"),('wr_addr','`WREG_NUL'),('ld_page',"1'b0")):
        got=table(v,op,8);assert got.get('DEC2',got.get('default'))==expected,(op,v,got)
print('PASS actual CONTROL: width-prefix continuation IF1B and 4 ED WAIT-sensitive controls')
n=0
for pending,dma,intr,ce,ld,ack,halt in product(range(2),repeat=7):
    e=dict(prefix_pending=pending,dmar_reg=dma,intr_reg=intr)
    de,ie=ev(di,e),ev(ii,e)
    state=('DMA1' if ack and de else 'INTA' if ack and ie else 'DEC1') if ce and ld else 'IF1B'
    tran='IDL' if de else 'IAK' if ie else 'IF'
    dma_ack=bool(ack and de)
    if pending:assert not(de or ie or dma_ack) and tran=='IF' and (state=='DEC1' if ce and ld else state=='IF1B')
    else:
        assert (de,ie)==(bool(dma),bool(intr))
        assert state==(('DMA1' if ack and dma else 'INTA' if ack and intr else 'DEC1') if ce and ld else 'IF1B')
    assert bool(not(halt or de))==bool(not halt and not(dma and not pending))
    n+=1
print(f'PASS prefix boundary arbitration / DMA priority / CE hold: {n:,} combinations')
# Each accepted ED DEC2 commits exactly once irrespective of previous WAIT.
n=0
for op,adi,pg,stall,ce_gap,old_mb,old_a,old_madl in product(
    (0x6d,0x6e,0x7d,0x7e,0x45),range(2),range(2),range(8),range(1,5),(0,1,255),(0,2,255),range(2)):
    a,b,k=old_a,old_mb,old_madl
    commits=0;old_commits=0;wait=0
    for ld in [0]*stall+[1]:
        e=dict(state_reg=2,DEC2=2,page_is_ed=pg,ld_ctrl=ld,adl_mode=adi)
        e['ed_ctrl_commit']=ev(ed,e)
        # CE gaps do not perform commits.
        for ce in [0]*ce_gap+[1]:
            old_commits+=int(bool(ce and pg and ld and not wait))
            if ce and e['ed_ctrl_commit']:
                commits+=1
                if op==0x7d:k=1
                if op==0x7e:k=0
                if ev(mb,e):
                    if op==0x6d:b=a
                    if op==0x6e:a=b
                if stall:assert wait==1
        wait=not ld
    assert commits==pg
    assert b==(old_a if pg and adi and op==0x6d else old_mb)
    assert a==(old_mb if pg and adi and op==0x6e else old_a)
    assert k==(1 if pg and op==0x7d else 0 if pg and op==0x7e else old_madl)
    # Old guard misses the sole accepted edge if DEC2 stalled.
    assert old_commits==int(bool(pg and stall==0))
    n+=1
print(f'PASS modeled WAIT release, CE gaps, MB read/write, STMIX/RSMIX: {n:,} cases')
# Exact previous stable RTL delta: only the two files and specified edits.
base=root.parent/'native_N12a4/fpga/Y80e_ADL/core_src'
if base.is_dir():
    old_t=(base/'y80_top.v').read_text();old_d=(base/'datapath.v').read_text()
    a=t.index('  // N12b: the IF1B');b=t.index('  wire abs_rr_loop',a)
    norm=t[:a]+t[b:];norm=norm.replace('.dmar_reg(boundary_dmar)','.dmar_reg(dmar_reg)').replace('.intr_reg(boundary_intr)','.intr_reg(intr_reg)')
    assert norm==old_t
    a=d.index('  // N12b: commit these ED');b=d.index('  // N12: native',a)
    norm=d[:a]+"  wire mb_commit = adl_mode && (state_reg == `sDEC2) &&\n                   (page_is_ed) && ld_ctrl && !wait_st;\n"+d[b:]
    norm=norm.replace('if (ed_ctrl_commit) begin','if (state_reg == `sDEC2 && page_is_ed && !wait_st) begin')
    norm=norm.replace('rreg_en && (!dmar_reg || prefix_pending) && !wait_st','rreg_en && !dmar_reg && !wait_st')
    if root.name == 'native_N12c1':
        norm=norm.replace('  // N12c1: relative branches retain the persistent PC width. A width\n'
                          '  // suffix does not change ADL for JR/DJNZ or their signed displacement.\n'
                          '  wire ctrl_rel = adl_mode && page_is_main &&',
                          '  wire ctrl_rel = native_ctrl && page_is_main &&')
    assert norm==old_d
    assert all((base/f.name).read_bytes()==f.read_bytes() for f in src.glob('*.v') if f.name not in ('datapath.v','y80_top.v'))
    print('PASS exact RTL diff vs N12a4: only prefix boundary and ED commit/R update')
# Independently reconstruct new test binaries.
s=(root/'sim/check_native_n12.py').read_text();ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
for name in ('ADL32P','ADL32Q'):
    b,labels=ns['assemble'](name+'.ASM')
    assert b==(root/'tests'/f'{name}.COM').read_bytes() and len(b)<0x8000
    assert b.count(b'\xfb')>0
    for k,v in labels.items():
        if k.startswith('fail_'):assert b[v-0x100]==0xfb
    if name=='ADL32P':
        for origin,px in product(('Z','A'),('SIS','LIS','SIL','LIL')):
            for case in ('','IX_','IY_','CB_'):
                assert f'fail_{case}{origin}_{px}_LEN' in labels
    else:
        assert 'loop' in labels and 'fail_NO_IRQ' in labels
        assert bytes([0xed,0x56,0x3a,0x9e,0xfc]) in b
        assert bytes([0x21,0xff,0xff,0xfb]) in b
        assert bytes([0xfe,0x04,0xd2]) in b
    print(f'PASS independent assembly {name}: {len(b):,} bytes')
p=root/'tests'
b=(p/'RUN12B.BAT').read_bytes()
assert b==(p/'RUN12A4.BAT').read_bytes()+b'ADL32P\r\nADL32Q\r\nADL27V\r\nADL27B\r\nADL28V\r\nADL28S\r\nADL29I\r\n'
assert len(set(b.splitlines()))==len(b.splitlines())==55
assert all((p/(x.decode()+'.COM')).is_file() for x in b.splitlines())
print('PASS RUN12B.BAT: 48 previous + 2 new + 5 existing IRQ tests; 55 unique')
print('LIMIT: extracted logic, model and binary checks only; HDL simulation/Gowin/board not executed.')
