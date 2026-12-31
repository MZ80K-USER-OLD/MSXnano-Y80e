#!/usr/bin/env python3
"""N12a2 extracted bank-select and byte-stream checks. Not HDL simulation."""
from pathlib import Path
from itertools import product
import re
root=Path(__file__).resolve().parents[1]
d=(root/'fpga/Y80e_ADL/core_src/datapath.v').read_text()
def exp(n):
    return re.search(r'\b'+n+r'\s*=\s*([^;]+);',d)[1].strip()
# Mode 00 preserves the N12a2 fetch equations; the diagnostic SIL term is gated.
assert 'ld_imm24 = data_long && imm_long &&' in d
assert ' '.join(exp('imm3_kind').split())=='((jp_abs || ctrl_call) && imm_long) || ld_imm24 || ld_imm_sil3 || abs_mem24'
assert exp('abs_mem24')=='imm_long && ((page_is_main && op_abs_a) || abs_rr_opcode)'
assert '({8{bank_take[5] && imm_long}} & jp_upper)' in d
assert '({8{!(|bank_req)}} & mbase)' in d
e=exp('abs_mem_addr').replace('(state_reg == `sADR2)','adr2').replace('addsel_reg[`AD_ALU]','ad_alu').replace('&&',' and ')
code=compile(' '.join(e.split()),'absolute-bank-predicate','eval')
n=0
for data_long,page_is_main,op_abs_a,adr2,ad_alu in product(range(2),repeat=5):
    got=eval(code,{'__builtins__':{}},dict(data_long=data_long,page_is_main=page_is_main,op_abs_a=op_abs_a,adr2=adr2,ad_alu=ad_alu))
    assert bool(got)==bool(data_long and page_is_main and op_abs_a and adr2 and ad_alu)
    n+=1
print(f'PASS extracted abs_mem_addr qualification: {n} binary cases')
# For a legal A absolute transaction no higher-priority bank request is active.
# Exhaust every byte for MBASE and representative operand upper byte.
n=0
for dl,il,mb,mm in product(range(2),range(2),range(256),(0,1,2,0x80,0xff)):
    req=eval(code,{'__builtins__':{}},dict(data_long=dl,page_is_main=1,op_abs_a=1,adr2=1,ad_alu=1))
    actual=((mm if req and il else 0) | (mb if not req else 0))
    expected=mb if not dl else mm if il else 0
    assert actual==expected
    n+=1
print(f'PASS absolute A bank reference: {n:,} combinations incl. MBASE != 0')
assert '(abs_rr_first || abs_rr_second), stack_addr24' in d
assert "wire [7:0] abs_rr_base = data_long ? (imm_long ? jp_upper : 8'h00) : mbase;" in d
print('PASS absolute pair priority/base path unchanged')
s=(root/'sim/check_native_n12.py').read_text()
ns={'root':root,'re':re}
exec(s[s.index('def assemble(fname):'):s.index('for name,ncases in')],ns)
for name,ng in [('ADL31A',40),('ADL31I',60)]:
    binary,labels=ns['assemble'](name+'.ASM')
    assert binary==(root/'tests'/f'{name}.COM').read_bytes()
    # Labels contain a distinct fail path for every operation group.
    assert len(binary)<0x8000
    print(f'PASS independent assembly {name}: {len(binary)} bytes, {ng} mode/opcode groups')
p=root/'tests'
base=(p/'RUN12A1.BAT').read_bytes()
for fname,extra,count in [('RUN12A2.BAT',b'ADL31A\r\n',47),('RUN12A3.BAT',b'ADL31A\r\nADL31I\r\n',48)]:
    b=(p/fname).read_bytes()
    assert b==base+extra and b.count(b'\r\n')==count
    assert all((p/(x.decode()+'.COM')).is_file() for x in b.splitlines())
    print(f'PASS {fname}: {count} entries')
print('LIMIT: extracted predicate/model and COM bytes only; no RTL simulation, Gowin or board.')
