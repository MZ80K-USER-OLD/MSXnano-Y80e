#!/usr/bin/env python3
"""Check a single declaration/assignment fix, recovering N3c exactly."""
from pathlib import Path
import hashlib,sys
root=Path(__file__).resolve().parents[1]
s=(root/'fpga/Y80e_ADL/y80e_core.v').read_text()
a = '  wire  [23:0] addr_reg_in;                                /* address register input       */'
b = '  wire  [23:0] addr_reg_in;                                /* address register input       */\n  // N3d: declare before ALUOUT port binding (Gowin EX3638/EX1998).\n  wire   [7:0] index_addr_upper;'
c = '  wire [7:0] index_addr_upper = (addr_disp_sum[16] ^ addb_in[7]) ?\n                                index_adjusted : index_upper;'
d = '  assign index_addr_upper = (addr_disp_sum[16] ^ addb_in[7]) ?\n                            index_adjusted : index_upper;'
assert s.count(b)==s.count(d)==1
assert s.index('wire   [7:0] index_addr_upper;') < s.index('.lea_upper(index_addr_upper)')
assert s.count('assign index_addr_upper =')==1
prior=s.replace(b,a).replace(d,c)
sha=hashlib.sha256(prior.encode()).hexdigest()
assert sha=='52995fbdfe8be57b9091741ee736c6cd3dcdb2d48783614a49dc52f53f35d58a',sha
if len(sys.argv)>1: Path(sys.argv[1]).write_text(prior)
print('PASS N3d explicit 8-bit declaration before ALUOUT port use, one continuous driver')
print('PASS exact N3c full RTL recovered; no changed arithmetic, state, CE, flags or other modules')
