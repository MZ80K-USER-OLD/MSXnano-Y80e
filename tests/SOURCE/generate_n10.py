#!/usr/bin/env python3
"""Generate two N10 COMs; private banks 01-03; PPI A8 read, PSG A0 select only."""
from generate_adl09 import Program
class Test(Program):
    def __init__(self,name):
        super().__init__(name); self.n=0; self.start(); self.db(0xf3)
    def begin(self,tag):
        self.n+=1;self.enter('step'+str(self.n));self.comment(tag)
    def leave(self,label):
        self.db(0x40,0xc3);self.addr(label);self.lab(label)
    def done_adl(self):
        self.leave('check'+str(self.n))
    def pair(self,op,v): self.db(op,v&255,(v>>8)&255,(v>>16)&255)
    def fail_if(self,op,tag):
        self.db(op);self.addr('fail_'+tag)
        if tag not in self.failures:self.failures.append(tag)
    def get(self,a,v,tag):
        self.begin(tag);self.absolute(0x3a,a);self.done_adl();self.check(v,tag)
    def linked(self,op,label,bank):self.db(op);self.addr(label);self.db(bank)
    def finish(self,scratch):
        self.db(0xfb);self.puts('passmsg');self.db(0xc3);self.addr('done')
        for tag in self.failures:
            self.lab('fail_'+tag);self.db(0xfb);self.puts('msg_'+tag);self.db(0xc3);self.addr('done')
        self.lab('done');self.db(0xfd,0xe1,0xdd,0xe1,0xc9)
        self.text('startmsg',self.name+' START');self.text('passmsg',self.name+' PASS')
        for tag in self.failures:self.text('msg_'+tag,self.name+' FAIL '+tag)
        self.lab(scratch);self.db(0)
        self.write()
def tst():
    p=Test('ADL24T')
    for tag,own,alias,a,z in [('ZERO',0x0f,0xf0,0xf0,True),('NZ',0x80,0x00,0x80,False)]:
        p.begin(tag)
        p.imm(alias);p.linked(0x32,'scratch',0)
        p.imm(own);p.linked(0x32,'scratch',2)
        p.linked(0x21,'scratch',2);p.imm(a)
        p.db(0x37,0xed,0x34) # SCF then TST A,(HL): carry clears, A unchanged
        p.done_adl()
        p.fail_if(0xc2 if z else 0xca,tag+'_Z')
        p.fail_if(0xda,tag+'_C')
        p.fail_if(0xfa if z else 0xf2,tag+'_S')
        p.check(a,tag+'_A')
    # .S uses MBASE, even if HLU=2. Native long PC remains unchanged.
    p.begin('SHORT');p.imm(0);p.linked(0x32,'scratch',0)
    p.imm(0xff);p.linked(0x32,'scratch',2)
    p.linked(0x21,'scratch',2);p.imm(0xff);p.db(0x52,0xed,0x34)
    p.done_adl();p.fail_if(0xc2,'SHORT_Z');p.check(0xff,'SHORT_A')
    # .L in short mode uses HLU; both bytes are fetched in the current
    # short program bank. First initialize both aliases in native mode.
    p.begin('LONG');p.imm(0xff);p.linked(0x32,'scratch',0)
    p.imm(0);p.linked(0x32,'scratch',2);p.linked(0x21,'scratch',2);p.done_adl()
    p.imm(0xff);p.db(0x49,0xed,0x34);p.fail_if(0xc2,'LONG_Z');p.check(0xff,'LONG_A')
    p.finish('scratch')
def io():
    p=Test('ADL24I')
    # Safe alias preflight: if bank select fails, only a reserved COM
    # byte is affected, not ordinary DOS memory or the FFFF slot latch.
    p.begin('PREFLIGHT')
    p.db(0xdb,0xa8,0x57)  # D = current primary-slot register, read only
    p.db(0x7a,0x2f);p.linked(0x32,'scratch',0);p.linked(0x32,'scratch',2)
    p.pair(0x01,0x1201a8);p.linked(0x21,'scratch',2);p.db(0xed,0xa2)
    p.linked(0x3a,'scratch',2);p.db(0xba);p.done_adl();p.fail_if(0xc2,'PREFLIGHT_MEM')
    p.begin('PREFLIGHT_ALIAS');p.linked(0x3a,'scratch',0);p.db(0x2f,0xba)
    p.done_adl();p.fail_if(0xc2,'PREFLIGHT_ALIAS')
    out_hl=0x028420;out_bc=0x028423
    # Standard inputs + moving-port inputs.  A8 is stable, A9 is
    # read-only but its result is not compared. For descending moving
    # repeat read A9 then A8; no writes to peripheral registers.
    cases=[('INI',0xa2,False,False,False),('IND',0xaa,True,False,False),
           ('INIR',0xb2,False,True,False),('INDR',0xba,True,True,False),
           ('INIM',0x82,False,False,True),('INDM',0x8a,True,False,True),
           ('INIMR',0x92,False,True,True),('INDMR',0x9a,True,True,True)]
    for tag,op,dec,repeat,moving in cases:
        start=0x020000 if dec else 0x01ffff
        n=2 if repeat else 1; delta=-1 if dec else 1
        port=0xa9 if dec and repeat and moving else 0xa8
        addresses=[start+delta*i for i in range(n)]
        a8_index=1 if port==0xa9 else 0
        p.begin(tag);p.db(0xdb,0xa8,0x57)
        for addr in addresses:
            p.db(0x7a,0x2f);p.absolute(0x32,addr)
        p.pair(0x01,(0x12<<16)|(n<<8)|port);p.pair(0x21,start)
        p.db(0xed,op)
        p.absolute(0x22,out_hl);p.db(0xed);p.absolute(0x43,out_bc)
        p.absolute(0x3a,addresses[a8_index]);p.db(0xba)
        p.done_adl();p.fail_if(0xc2,tag+'_DATA')
        if repeat and not moving:
            p.begin(tag+'_DATA2');p.absolute(0x3a,addresses[1]);p.db(0xba)
            p.done_adl();p.fail_if(0xc2,tag+'_DATA2')
        final=start+delta*n;finalc=(port+delta*n)&255 if moving else port
        for i in range(3):p.get(out_hl+i,(final>>(8*i))&255,tag+'_HL'+str(i))
        for i,v in enumerate([finalc,0,0x12]):p.get(out_bc+i,v,tag+'_BC'+str(i))
    # Port A0 selects PSG register; does NOT write PSG data (A1).
    # Moving-output repeat deliberately uses B=1 to avoid writing A1.
    for tag,op,dec,repeat,moving in [
        ('OUTI',0xa3,False,False,False),('OUTD',0xab,True,False,False),
        ('OTIR',0xb3,False,True,False),('OTDR',0xbb,True,True,False),
        ('OTIM',0x83,False,False,True),('OTDM',0x8b,True,False,True),
        ('OTIMR',0x93,False,True,True),('OTDMR',0x9b,True,True,True)]:
        start=0x020000 if dec else 0x01ffff
        n=2 if repeat and not moving else 1; delta=-1 if dec else 1
        p.begin(tag)
        for i in range(n):p.store(start+delta*i,0)
        p.pair(0x01,0x1200a0|(n<<8));p.pair(0x21,start);p.db(0xed,op)
        p.absolute(0x22,out_hl);p.db(0xed);p.absolute(0x43,out_bc);p.done_adl()
        final=start+delta*n;finalc=(0xa0+delta*n)&255 if moving else 0xa0
        for i in range(3):p.get(out_hl+i,(final>>(8*i))&255,tag+'_HL'+str(i))
        for i,v in enumerate([finalc,0,0x12]):p.get(out_bc+i,v,tag+'_BC'+str(i))
    p.finish('scratch')
if __name__=='__main__':tst();io()
