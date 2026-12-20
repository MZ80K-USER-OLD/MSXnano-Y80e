#!/usr/bin/env python3
"""Simulation-only directed instruction stream; the testbench checks registers/flags."""
from generate_adl09 import Program
p=Program('INCWIDTH')
p.start()
count=0
# Canonical instructions, all four width suffixes, bare ADL and bare Z80.
# The full 24-bit wrap is safe: these pointers are never dereferenced.
for reg,idx,ld,inc,dec in [('BC',None,0x01,0x03,0x0b),('DE',None,0x11,0x13,0x1b),
                           ('HL',None,0x21,0x23,0x2b),('IX',0xdd,0x21,0x23,0x2b),
                           ('IY',0xfd,0x21,0x23,0x2b)]:
    for bank in range(2 if idx is None else 1):
        if bank: p.db(0xd9) # EXX before ADL entry, restore after pair test
        for adl,prefix in [(True,None),(True,0x40),(True,0x49),(True,0x52),(True,0x5b),
                           (False,None),(False,0x40),(False,0x49),(False,0x52),(False,0x5b)]:
            for opcode,value in [(inc,0x12ffff),(dec,0x120000),
                                 (inc,0xffffff),(dec,0x000000),
                                 (inc,0x123456),(dec,0x123456)]:
                count+=1
                p.enter('setup'+str(count))
                if idx is not None: p.db(idx)
                p.db(ld,value&255,(value>>8)&255,(value>>16)&255)
                # Preserve nontrivial flags across INC/DEC; carry set.
                p.db(0xaf,0x37) # XOR A, SCF
                if not adl: p.leave('short'+str(count))
                if prefix is not None: p.db(prefix)
                if idx is not None: p.db(idx)
                p.db(opcode)
                if adl: p.leave('leave'+str(count))
        if bank: p.db(0xd9)
p.end();p.write()
print('Directed INC/DEC instructions:',count)
