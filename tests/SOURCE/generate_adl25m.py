#!/usr/bin/env python3
"""MSX-DOS ADL25M: comparative Z80/ADL OUTD2 diagnostics.
Produces a COM at ORG 0100h and equivalent db/dw ASM, no assembler required.
No CPU RTL changes. Uses only reserved COM bytes in MBASE=0.
"""
from pathlib import Path
import re
HERE=Path(__file__).resolve().parent
class P:
    def __init__(self):
        self.b=bytearray();self.lines=['org 0100h'];self.labels={};self.fix=[];self.cases=[]
    def db(self,*xs):
        self.b.extend(xs);self.lines.append('    db '+','.join(f'0{x:02X}h' for x in xs))
    def label(self,name):
        assert name not in self.labels
        self.labels[name]=0x100+len(self.b);self.lines.append(name+':')
    def addr(self,name,add=0):
        self.fix.append((len(self.b),name,add));self.b.extend(b'\0\0')
        self.lines.append('    dw '+name+(f'{add:+d}' if add else ''))
    def opaddr(self,op,name,long=False,add=0):
        self.db(op);self.addr(name,add)
        if long:self.db(0)
    def enter(self,name):
        self.db(0xf3,0x5b,0xc3);self.addr(name);self.db(0);self.label(name)
    def leave(self,name):
        self.db(0x40,0xc3);self.addr(name);self.label(name)
    def jp(self,op,name,long=False):self.opaddr(op,name,long)
    def puts(self,name):
        self.opaddr(0x11,name);self.db(0x0e,0x09,0xcd,5,0)
    def noload(self,name,long=False):self.opaddr(0x32,name,long)
    def ld_pair(self,op,n,long=False):
        self.db(op,n&255,(n>>8)&255)
        if long:self.db((n>>16)&255)
    def ascii(self,name,s):self.label(name);self.db(*s.encode('ascii'),13,10,36)
    def seal(self):
        for i,name,add in self.fix:
            addr=self.labels[name]+add
            assert 0x100<=addr<0x10000
            self.b[i:i+2]=addr.to_bytes(2,'little')
        assert len(self.b)<0x7000
def mark_z(p,tag,index,long):
    # LD and JP do not modify flags. Record whether JP NZ was taken.
    # Marker handling changes the instruction stream, so ADL25D remains the
    # independent unmodified-original-path test.
    p.db(0x3e,ord('0'));p.jp(0xc2,tag,long);p.db(0x3e,ord('1'));p.label(tag)
    p.opaddr(0x32,'results_z',long,index)
def make():
    p=P();p.puts('start');p.db(0xdd,0xe5,0xfd,0xe5)
    cases=[]
    for op,val,count in [(0xac,0x80,1),(0xac,0,1),(0xa4,0x80,1),(0xac,0x80,2),(0xab,0x80,1)]:
        for long in (False,True):
            cases.append((op,val,count,long,0))
    cases.append((0xac,0x80,1,True,0x12))
    for index,(op,val,count,long,upper) in enumerate(cases):
        tag=f'c{index}';mode='L' if long else 'S'
        family={0xac:'D2',0xa4:'I2',0xab:'D'}[op]
        # Start every case in short mode. Initialize snapshots to zero in
        # short mode, so high bytes in S displays are explicitly placeholders.
        p.lines.append(f'; {mode} {family} data={val:02X} B={count:02X}')
        p.db(0xf3,0x3e,0x00)
        for i in range(9):p.opaddr(0x32,'snapshot',False,i)
        # Set initial Z to opposite expected using XOR A or OR A (A=1).
        # All subsequent setup LD instructions preserve flags.
        if count==1:p.db(0x3e,1,0xb7) # OR A => Z=0
        else:p.db(0xaf) # XOR A => Z=1
        if long:p.enter(tag+'_native')
        p.db(0x3e,val);p.noload('scratch_data',long)
        p.ld_pair(0x01,(upper<<16)|(count<<8)|0xa0,long)
        p.ld_pair(0x11,(upper<<16)|0x12a0,long)
        p.opaddr(0x21,'scratch_data',long)
        p.label(tag+'_out')
        p.db(0xed,op)
        mark_z(p,tag+'_after_out',0,long)
        p.opaddr(0x22,'snapshot',long,0)
        p.db(0xed);p.opaddr(0x43,'snapshot',long,3)
        p.db(0xed);p.opaddr(0x53,'snapshot',long,6)
        mark_z(p,tag+'_after_store',1,long)
        if long:p.leave(tag+'_short')
        # No flag-changing instruction before capture. Use the original,
        # safe short DOS stack; no native SPL access.
        p.db(0xf5,0xe1,0x7d);p.noload('results_f')
        # Prepare a per-case text with measured Z0/Z1, F and snapshots.
        suffix=f' U{upper:02X}' if upper else ''
        line=f'{mode} {family} {val:02X} B{count}{suffix} Z=__ F=__\r\nHL=______ BC=______ DE=______'
        msg=tag+'_msg'
        zpos=line.index('Z=')+2
        for j in range(2):
            p.opaddr(0x3a,'results_z',False,j);p.opaddr(0x32,msg,False,zpos+j)
        fields=[('results_f',0,line.index('F=')+2)]
        for key,o in [('HL',0),('BC',3),('DE',6)]:
            pos=line.index(key+'=')+len(key)+1
            for j in range(3):fields.append(('snapshot',o+2-j,pos+2*j))
        for name,offset,pos in fields:
            p.opaddr(0x3a,name,False,offset);p.opaddr(0x21,msg,False,pos);p.jp(0xcd,'hexbyte')
        p.db(0xfb);p.puts(msg)
        p.cases.append((tag,line,op,val,count,long,upper))
    p.puts('endmsg');p.db(0xfb,0xfd,0xe1,0xdd,0xe1,0xc9)
    # Format a byte as two characters into (HL),(HL+1), no BDOS while DI.
    p.label('hexbyte');p.db(0xf5,0x0f,0x0f,0x0f,0x0f);p.jp(0xcd,'hexnib');p.db(0xf1)
    p.label('hexnib');p.db(0xe6,0x0f,0xfe,0x0a,0x38,0x02,0xc6,0x07,0xc6,0x30,0x77,0x23,0xc9)
    p.ascii('start','ADL25M START (S=Z80 L=ADL)\r\nZ=immediate,after stores')
    p.ascii('endmsg','ADL25M END')
    for tag,line,*_ in p.cases:p.ascii(tag+'_msg',line)
    p.label('results_z');p.db(0,0)
    p.label('results_f');p.db(0)
    p.label('snapshot');p.db(*([0]*9))
    # Leave a dedicated byte on each side, ensuring INC/DEC(HL) addresses
    # are also within the COM. OUT instruction does not write them.
    p.label('scratch_guard0');p.db(0x55)
    p.label('scratch_data');p.db(0)
    p.label('scratch_guard1');p.db(0xaa)
    p.seal()
    for idx,(tag,line,op,val,count,long,upper) in enumerate(p.cases):
        start=p.labels[tag+'_out']-0x100
        assert p.b[start:start+2]==bytes((0xed,op))
        assert p.b[start+2:start+5]==bytes((0x3e,ord('0'),0xc2))
        expected=1 if count==1 else 0
        hl=p.labels['scratch_data']+(1 if op==0xa4 else -1)
        bc=(upper<<16)|((count-1)<<8)|(0xa0+(1 if op==0xa4 else -1 if op==0xac else 0))
        print(f'{line.split(chr(13))[0].split(" Z=")[0]} expected Z={expected}{expected} F.bit6={expected} HL={hl:06X} BC={bc:06X} DE={(upper<<16)|0x12a0:06X}')
    return p
if __name__=='__main__':
    p=make()
    (HERE.parent/'ADL25M.COM').write_bytes(p.b)
    (HERE/'ADL25M.ASM').write_text('\n'.join(p.lines)+'\n')
    print('Generated',len(p.b),'bytes')
