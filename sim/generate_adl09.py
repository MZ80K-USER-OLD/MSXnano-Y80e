#!/usr/bin/env python3
"""Generate exact MSX-DOS COM images and db/dw source, no assembler needed."""
from pathlib import Path
import re
HERE=Path(__file__).resolve().parent
class Program:
    def __init__(self,name):
        self.name=name; self.code=bytearray(); self.lines=['org 0100h']; self.labels={}; self.fix=[]; self.failures=[]
    def db(self,*data):
        self.code.extend(data); self.lines.append('    db '+','.join(f'0{x:02X}h' for x in data))
    def addr(self,label,offset=0):
        self.fix.append((len(self.code),label,offset)); self.code.extend(b'\0\0'); self.lines.append('    dw '+label+(f'{offset:+d}' if offset else ''))
    def lab(self,label):
        assert label not in self.labels; self.labels[label]=0x100+len(self.code); self.lines.append(label+':')
    def comment(self,s): self.lines.append('; '+s)
    def puts(self,label):
        self.db(0x11); self.addr(label); self.db(0x0e,9,0xcd,5,0)
    def text(self,label,s): self.lab(label); self.db(*s.encode('ascii'),13,10,36)
    def enter(self,label):
        self.db(0xf3,0x5b,0xc3); self.addr(label); self.db(0); self.lab(label)
    def leave(self,label):
        self.db(0x40,0xc3); self.addr(label); self.lab(label); self.db(0xfb)
    def check(self,expected,label):
        self.db(0xfe,expected,0xc2); self.addr('fail_'+label)
        if label not in self.failures: self.failures.append(label)
    def imm(self,v): self.db(0x3e,v)
    def absolute(self,op,a): self.db(op,a&255,(a>>8)&255,(a>>16)&255)
    def store(self,a,v): self.imm(v); self.absolute(0x32,a)
    def idx(self,p,a): self.db(p,0x21,a&255,(a>>8)&255,(a>>16)&255)
    def ixdisp(self,p,op,d,width=None):
        if width is not None: self.db(width)
        self.db(p,op,d&255)
    def start(self):
        self.puts('startmsg'); self.db(0xdd,0xe5,0xfd,0xe5)
    def end(self):
        self.puts('passmsg'); self.db(0xc3); self.addr('done')
        for label in self.failures:
            self.lab('fail_'+label); self.puts('msg_'+label); self.db(0xc3); self.addr('done')
        self.lab('done'); self.db(0xfd,0xe1,0xdd,0xe1,0xc9)
        self.text('startmsg',self.name+' START')
        self.text('passmsg',self.name+' PASS')
        for label in self.failures: self.text('msg_'+label,self.name+' FAIL '+label)
    def write(self):
        for offset,label,delta in self.fix:
            a=self.labels[label]+delta; self.code[offset:offset+2]=a.to_bytes(2,'little')
        (HERE/(self.name+'.COM')).write_bytes(self.code)
        (HERE/(self.name+'.ASM')).write_text('\n'.join(self.lines)+'\n')

def native():
    p=Program('ADL09'); p.start()
    # Use only private RAM banks 01..04. Cross 64K in both directions.
    cases=[('IX_ZERO',0xdd,0x028100,0),('IX_PLUS',0xdd,0x028100,127),
           ('IX_MINUS',0xdd,0x028180,-128),('IX_CARRY',0xdd,0x01ffff,1),
           ('IX_BORROW',0xdd,0x020000,-1),('IY_ZERO',0xfd,0x038100,0),
           ('IY_PLUS',0xfd,0x038100,127),('IY_MINUS',0xfd,0x038180,-128),
           ('IY_CARRY',0xfd,0x02ffff,1),('IY_BORROW',0xfd,0x030000,-1)]
    for n,(tag,pfx,base,d) in enumerate(cases):
        a=(base+d)&0xffffff
        # Set every other testable private bank at the same low address to
        # different sentinels, including the unadjusted bank for crossing cases.
        aliases=[(bank<<16)|(a&0xffff) for bank in range(1,5) if bank!=a>>16]
        val=(0x30+n); write=(0x60+n)
        p.comment(f'{tag}: {base:06X} {d:+d} = {a:06X}')
        p.enter('read_'+tag)
        p.store(a,val)
        for i,x in enumerate(aliases): p.store(x,0x90+i)
        p.idx(pfx,base); p.imm(0xa5); p.ixdisp(pfx,0x7e,d)
        p.leave('readcheck_'+tag); p.check(val,tag+'_READ')
        p.enter('write_'+tag); p.imm(write); p.ixdisp(pfx,0x77,d)
        p.imm(0xa5); p.absolute(0x3a,a)
        p.leave('writecheck_'+tag); p.check(write,tag+'_WRITE')
        for i,x in enumerate(aliases):
            p.enter(f'alias_{tag}_{i}'); p.absolute(0x3a,x)
            p.leave(f'aliascheck_{tag}_{i}'); p.check(0x90+i,tag+'_ALIAS')
    p.end(); p.write()

def mixed():
    p=Program('ADL09S'); p.start()
    # Private data at 02:xxxx, same low address as a reserved COM byte.
    # In native mode .S (52) uses MBASE; in short mode .L (49) uses IXU/IYU.
    for tag,pfx in [('IX',0xdd),('IY',0xfd)]:
        # Link all variant addresses to a scratch byte within the COM image.
        p.enter('setup_'+tag)
        p.imm(0x43); p.db(0x32); p.addr('scratch_'+tag); p.db(0)
        p.imm(0x83); p.db(0x32); p.addr('scratch_'+tag); p.db(2)
        p.db(pfx,0x21); p.addr('scratch_'+tag); p.db(2)
        p.imm(0xa5); p.ixdisp(pfx,0x7e,0,0x52)
        p.leave('shortread_'+tag); p.check(0x43,tag+'_S_READ')
        p.enter('shortwrite_'+tag); p.imm(0x54); p.ixdisp(pfx,0x77,0,0x52)
        p.db(0x3a); p.addr('scratch_'+tag); p.db(0)
        p.leave('shortcheck_'+tag); p.check(0x54,tag+'_S_WRITE')
        p.db(0xf3); p.imm(0xa5); p.ixdisp(pfx,0x7e,0,0x49); p.db(0xfb)
        p.check(0x83,tag+'_L_READ')
        p.db(0xf3); p.imm(0x94); p.ixdisp(pfx,0x77,0,0x49); p.db(0xfb)
        p.enter('longcheck_'+tag); p.db(0x3a); p.addr('scratch_'+tag); p.db(2)
        p.leave('longread_'+tag); p.check(0x94,tag+'_L_WRITE')
        p.db(0x3a); p.addr('scratch_'+tag); p.check(0x54,tag+'_S_ALIAS')
        # Native Z80 indexed addressing after a prefixed long access.
        p.imm(0x65); p.ixdisp(pfx,0x77,0); p.imm(0xa5)
        p.ixdisp(pfx,0x7e,0); p.check(0x65,tag+'_Z80')
        p.db(0x3a); p.addr('scratch_'+tag); p.check(0x65,tag+'_Z80_STORE')
        # Short-mode nonzero displacements; both target the same in-COM byte.
        for disp,delta,value,suf in [(127,-127,0x76,'PLUS'),(-128,128,0x87,'MINUS')]:
            p.db(pfx,0x21); p.addr('scratch_'+tag,delta)
            p.imm(value); p.ixdisp(pfx,0x77,disp); p.imm(0xa5)
            p.ixdisp(pfx,0x7e,disp); p.check(value,tag+'_Z80_'+suf)
            p.db(0x3a); p.addr('scratch_'+tag); p.check(value,tag+'_Z80_'+suf+'_STORE')
        p.enter('final_'+tag); p.db(0x3a); p.addr('scratch_'+tag); p.db(2)
        p.leave('finalcheck_'+tag); p.check(0x94,tag+'_L_ALIAS')
    p.end()
    p.lab('scratch_IX'); p.db(0)
    p.lab('scratch_IY'); p.db(0)
    p.write()
if __name__=='__main__': native(); mixed()
