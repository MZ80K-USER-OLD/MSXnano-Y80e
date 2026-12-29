#!/usr/bin/env python3
"""MSX fixed-FF IM0: observe BIOS JIFFY via normal RST38.
No vector overwrite, no HALT, no private RAM writes; restore IM1."""
from pathlib import Path
from generate_n10 import Test

def main():
    p=Test('ADL29I')
    # NORMAL MSX-DOS context: Z80, MADL=0, MBASE=0, IM1 and VDP IRQ enabled.
    # First confirm IM1 ticks, then choose IM0 and wait for the NEXT tick.
    # Both loops are bounded. DI/IM1/EI before all DOS output.
    for tag,mode in [('IM1',0x56),('IM0',0x46)]:
        p.comment(tag+' JIFFY poll, fixed interrupt data FF -> RST38')
        p.db(0xf3,0xed,mode)  # DI; IM n
        p.db(0x3a,0x9e,0xfc,0x57) # LD A,(JIFFY); LD D,A
        p.db(0x01,0xff,0xff,0xfb) # LD BC,FFFF; EI
        p.lab('poll_'+tag)
        p.db(0x3a,0x9e,0xfc,0xba,0xc2);p.addr('tick_'+tag) # CP D; JP NZ
        p.db(0x0b,0x78,0xb1,0xc2);p.addr('poll_'+tag) # DEC BC; LD A,B; OR C
        p.db(0xf3,0xed,0x56,0xfb,0xc3);p.addr('fail_'+tag+'_NO_IRQ')
        p.failures.append(tag+'_NO_IRQ')
        p.lab('tick_'+tag)
        p.db(0xf3,0xed,0x56,0xfb)
    p.end();p.write()
    here=Path(__file__).resolve().parent
    (here/(p.name+'.COM')).replace(here.parent/(p.name+'.COM'))

if __name__=='__main__':main()
