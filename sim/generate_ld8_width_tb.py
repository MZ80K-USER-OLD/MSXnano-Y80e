#!/usr/bin/env python3
"""Supplementary simulation-only width and alias test (not needed on SD)."""
from generate_adl09 import Program
p=Program('LD8WIDTH')
p.start()
for tag,ix,disp in [('HL',None,0),('IX',0xdd,3),('IY',0xfd,-3)]:
    scratch='scratch_'+tag
    def op(opcode,width=None,imm=None):
        if width is not None: p.db(width)
        if ix is not None: p.db(ix)
        p.db(opcode)
        if ix is not None: p.db(disp&255)
        if imm is not None: p.db(imm)
    def abs24(opcode,bank):
        p.db(opcode); p.addr(scratch); p.db(bank)
    def check_b(val,label):
        p.db(0x78); p.check(val,tag+'_'+label)
    p.enter('setup_'+tag)
    p.imm(0x43); abs24(0x32,0)
    p.imm(0x83); abs24(0x32,2)
    if ix is not None: p.db(ix)
    p.db(0x21); p.addr(scratch,-disp); p.db(2)
    # Short override while ADL=1: LD B,(rr), LD (rr),C, LD (rr),n.
    op(0x46,0x52); p.leave('sread_'+tag); check_b(0x43,'S_READ')
    p.enter('swrite_'+tag); p.db(0x0e,0x54); op(0x71,0x52)
    abs24(0x3a,0); p.leave('sc_'+tag); p.check(0x54,tag+'_S_WRITE')
    p.enter('simm_'+tag); op(0x36,0x52,0x65)
    abs24(0x3a,0); p.leave('sic_'+tag); p.check(0x65,tag+'_S_IMM')
    # Long override while ADL=0: selected long bank must retain 0x83.
    op(0x46,0x49); check_b(0x83,'L_READ')
    p.db(0x0e,0x94); op(0x71,0x49)
    p.enter('lwrite_'+tag); abs24(0x3a,2)
    p.leave('lwc_'+tag); p.check(0x94,tag+'_L_WRITE')
    op(0x36,0x49,0xa6)
    p.enter('limm_'+tag); abs24(0x3a,2)
    p.leave('lic_'+tag); p.check(0xa6,tag+'_L_IMM')
    # Unprefixed Z80 operations, with upper register still nonzero.
    op(0x46); check_b(0x65,'Z80_READ')
    p.db(0x0e,0x76); op(0x71)
    p.db(0x3a); p.addr(scratch); p.check(0x76,tag+'_Z80_WRITE')
    op(0x36,None,0x87)
    p.db(0x3a); p.addr(scratch); p.check(0x87,tag+'_Z80_IMM')
    p.enter('alias_'+tag); abs24(0x3a,2)
    p.leave('aliasc_'+tag); p.check(0xa6,tag+'_ALIAS')
p.end()
for tag in ('HL','IX','IY'): p.lab('scratch_'+tag); p.db(0)
p.write()
