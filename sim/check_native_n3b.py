#!/usr/bin/env python3
"""Exact-source proof for N3b alias wiring; no HDL simulation claimed."""
from pathlib import Path
import re,hashlib,sys
root=Path(__file__).resolve().parents[1]
src=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
block='''  // N3b: assemble the native writeback interface only. Keep the N2
  // low ALUOUT, upper-source mux and both local exchange muxes intact.
  // No new arithmetic, selection, clock enable, register, or state.
  wire [23:0] data_bus24 = {upper_write_data, data_bus};
  wire [23:0] de_write_data24 = {upper_de_data, de_reg_in};
  wire [23:0] hl_write_data24 = {upper_hl_data, data_bus};
'''
assert src.count(block)==1
aliases=dict((name,(upper,lower)) for name,upper,lower in re.findall(
    r'wire \[23:0\] (\w+) = \{(\w+), (\w+)\};',block))
assert aliases=={'data_bus24':('upper_write_data','data_bus'),
                 'de_write_data24':('upper_de_data','de_reg_in'),
                 'hl_write_data24':('upper_hl_data','data_bus')}
old=src.replace(block,'')
count=0
for n in ('m_bc','a_bc','m_de','a_de','m_hl','a_hl','ix','iy'):
    pair=n[-2:]
    bus={'de':'de_write_data24','hl':'hl_write_data24'}.get(pair,'data_bus24')
    upper,lower=aliases[bus]
    for sl in ('23:16','15:8','7:0'):
        pat=r'('+n+r'24_reg\['+sl+r'\]\s*<=\s*)'+bus+r'\['+sl+r'\];'
        data=upper if sl=='23:16' else lower+'['+sl+']'
        old,num=re.subn(pat,lambda m:m[1]+data+';',old)
        assert num==1,(n,sl,num)
        count+=num
assert count==24
# Full source, including ALL modules, reset/WAIT/CE/addresses/flags,
# is byte-identical after substituting only the three wire aliases.
sha=hashlib.sha256(old.encode()).hexdigest()
assert sha=='028256852b3a8bcbe530fe160622231a5921f5008ef0cb7de9247803aed4d255',sha
if len(sys.argv)>1:
    assert old.encode()==Path(sys.argv[1]).read_bytes()
print('PASS 24 byte-lane wire aliases, exact full N2 source recovered')
print('PASS ALULOG, ALUOUT, ALUMATH, control, memory/address logic, all byte CE and reset processes unchanged')
print('No added logic operation, mux, FF, state, or cycle in RTL. Gowin mapping/routing and hardware not yet tested.')
