#!/usr/bin/env python3
"""Small independent instruction-semantics model for these future COM binaries.
Not a general eZ80 emulator, not RTL, not an instruction timing model.
Rejects unimplemented model instructions, checks START/PASS and return."""
from pathlib import Path
import sys
HERE=Path(__file__).parent
P=['BC','DE','HL','SP']
R=['B','C','D','E','H','L',None,'A']
class CPU:
    def __init__(self,code,event=None):
        self.m=bytearray(1<<24); self.m[0x100:0x100+len(code)]=code
        self.pc=0x100; self.adl=False; self.mbase=0; self.sp=[0xeffe,0]
        self.m[0xeffe:0xf000]=b'\x00\x00'
        self.r=dict.fromkeys(['BC','DE','HL','IX','IY','A'],0)
        self.alt=dict.fromkeys(P[:-1],0);self.z=self.c=self.s=self.p=False;self.messages=[]
        self.iff=False;self.madl=False;self.i=0;self.im=1;self.event=event;self.fired=False;self.af_alt=(0,False,False,False,False)
    def fetch(self):
        v=self.m[self.pc];self.pc=(self.pc+1)&(0xffffff if self.adl else 0xffff);return v
    def imm(self,n):
        return sum(self.fetch()<<(8*i) for i in range(n))
    def mr(self,a,n=1):return sum(self.m[(a+i)&0xffffff]<<(8*i) for i in range(n))
    def mw(self,a,v,n=1):
        for i in range(n):self.m[(a+i)&0xffffff]=(v>>(8*i))&255
    def pop(self,n,sp):
        v=self.mr(self.sp[sp],n); self.sp[sp]=(self.sp[sp]+n)&(0xffffff if sp else 0xffff);return v
    def push(self,v,n,sp):
        self.sp[sp]=(self.sp[sp]-n)&(0xffffff if sp else 0xffff);self.mw(self.sp[sp],v,n)
    def pair(self,r,w):
        return (self.sp[int(w)] if r=='SP' else self.r[r])&((1<<(24 if w else 16))-1)
    def setpair(self,r,v,w):
        mask=(1<<(24 if w else 16))-1;v&=mask
        if r=='SP':self.sp[int(w)]=v
        else:self.r[r]=v|(self.r[r]&~mask)
    def reg(self,i):
        if i==7:return self.r['A']
        return (self.r[P[i//2]]>>(8 if i%2==0 else 0))&255
    def setreg(self,i,v):
        v&=255
        if i==7:self.r['A']=v;return
        shift=8 if i%2==0 else 0;pair=P[i//2];self.r[pair]=(self.r[pair]&~(255<<shift))|(v<<shift)
    def flags(self,v,carry=None):
        v&=255;self.z=v==0;self.s=bool(v&128);self.p=(v.bit_count()%2)==0
        if carry is not None:self.c=carry
    def cond(self,x):return [not self.z,self.z,not self.c,self.c,not self.p,self.p,not self.s,self.s][x]
    def run(self):
        for step in range(200000):
            if self.pc==0 and not self.adl:
                assert not self.adl and self.sp[0]==0xf000 and self.mbase==0 and not self.madl,(self.adl,hex(self.sp[0]),self.mbase,self.madl)
                assert len(self.messages)==2 and self.messages[0].endswith(' START') and self.messages[1].endswith(' PASS'),self.messages
                return step
            if self.pc==5 and not self.adl:
                assert self.reg(1)==9
                a=self.pair('DE',False);end=self.m.index(36,a);self.messages.append(self.m[a:end].decode().strip());self.pc=self.pop(2,0);continue
            # Artificial single interrupt edge, NOT a test of any MSX hardware.
            if self.event and not self.fired and ((self.event!='MIXZ' and self.pc==0x0180a0) or (self.event=='MIXZ' and not self.adl and self.mbase==0xff and self.iff)):
                assert (self.event=='MIXZ' or self.adl) and (self.event=='NMI' or self.iff)
                self.push(self.pc,3 if self.adl else 2,1)
                if self.madl:self.push(3 if self.adl else 2,1,1)
                self.adl=True;self.iff=False;self.fired=True
                self.pc=0x66 if self.event=='NMI' else (0x38 if self.im==1 else self.mr((self.i<<8)|0xfe,3))
            ip=self.pc;o=self.fetch();wd=wi=self.adl;pref=None;idx=None
            if o in [0x40,0x49,0x52,0x5b]:
                pref=o;wd=bool(o&8);wi=bool(o&16);o=self.fetch()
            n=3 if wd else 2;ni=3 if wi else 2;mask=(1<<(8*n))-1
            if o in [0xdd,0xfd]:idx='IX' if o==0xdd else 'IY';o=self.fetch()
            hl=idx or 'HL'
            # address helper consumes signed displacement only on indexed memory operands.
            def disp():
                d=self.fetch();return d-256 if d&128 else d
            def ea():return (self.pair(hl,wd)+(disp() if idx else 0))&mask
            # Extended indexed LD before ordinary DD/FD opcode interpretations.
            if idx and o in [7,0x17,0x27,0xf,0x1f,0x2f,0x31,0x37,0x3e,0x3f]:
                a=ea()
                pair=P[o>>4] if o>>4<3 else (('IY' if idx=='IX' else 'IX') if o in (0x31,0x3e) else idx)
                if o&8:self.mw(a,self.pair(pair,wd),n)
                else:self.setpair(pair,self.mr(a,n),wd)
                continue
            if o in [0xf3,0xfb]:self.iff=(o==0xfb);continue
            if o==0:continue
            if o==0x08:
                prev=(self.r['A'],self.z,self.c,self.s,self.p)
                self.r['A'],self.z,self.c,self.s,self.p=self.af_alt;self.af_alt=prev;continue
            if o==0xdb:self.fetch();self.r['A']=0;continue
            if o==0x37:self.c=True;continue
            if o in [0xb7,0xaf]:
                if o==0xaf:self.r['A']=0
                self.flags(self.r['A'],False);continue
            if o==0xfe:
                a=self.r['A'];v=self.fetch();self.flags(a-v,a<v);continue
            if o==0xc3 or o&0xc7==0xc2:
                a=self.imm(ni);take=o==0xc3 or self.cond((o>>3)&7)
                if take:
                    if pref is not None:self.adl=wi
                    self.pc=a
                continue
            if o==0xe9:self.pc=self.pair(hl,wd);continue
            if o in [0x18,0x20,0x28,0x30,0x38]:
                d=disp()
                if o==0x18 or self.cond((o-0x20)//8):self.pc=(self.pc+d)&mask
                continue
            if o==0xcd or o&0xc7==0xc4:
                a=self.imm(ni)
                if o!=0xcd and not self.cond((o>>3)&7):continue
                if pref is None:self.push(self.pc,3 if self.adl else 2,int(self.adl))
                elif not self.adl and wi:self.push(self.pc,2,1);self.push(2,1,1);self.adl=True
                elif self.adl and not wi:
                    self.push(self.pc,2,0);self.push(self.pc>>16,1,1);self.push(3,1,1);self.adl=False
                elif self.adl and wi:self.push(self.pc,3,1);self.push(3,1,1)
                else:raise AssertionError('Unsupported mixed CALL')
                self.pc=a;continue
            if o&0xc7==0xc7:
                self.push(self.pc,3 if self.adl else 2,int(self.adl));self.pc=o&0x38;continue
            if o==0xc9 or o&0xc7==0xc0:
                if o!=0xc9 and not self.cond((o>>3)&7):continue
                old=self.adl
                if pref is None:self.pc=self.pop(3 if old else 2,int(old))
                else:
                    marker=self.pop(1,1);assert marker in (2,3),marker
                    self.adl=(marker==3)
                    if old:self.pc=self.pop(3 if self.adl else 2,1)
                    elif self.adl:self.pc=(self.pop(1,1)<<16)|self.pop(2,0)
                    else:self.pc=self.pop(2,0)
                continue
            if o&0xcf==0x01:
                pair=P[(o>>4)&3];pair=hl if pair=='HL' else pair
                self.setpair(pair,self.imm(ni),wd);continue
            if o&0xcf in (0x03,0x0b):
                pair=P[(o>>4)&3];pair=hl if pair=='HL' else pair
                self.setpair(pair,self.pair(pair,wd)+(1 if o&8==0 else -1),wd);continue
            if o&0xcf==0x09:
                pair=P[(o>>4)&3];pair=hl if pair=='HL' else pair
                a=self.pair(hl,wd)+self.pair(pair,wd);self.setpair(hl,a,wd);self.c=a>mask;continue
            if o in [0x22,0x2a,0x32,0x3a]:
                a=self.imm(ni)&mask
                if o==0x22:self.mw(a,self.pair(hl,wd),n)
                elif o==0x2a:self.setpair(hl,self.mr(a,n),wd)
                elif o==0x32:self.mw(a,self.r['A'])
                else:self.r['A']=self.mr(a)
                continue
            if o in [2,0x0a,0x12,0x1a]:
                a=self.pair('BC' if o<0x10 else 'DE',wd)
                if o&8:self.r['A']=self.mr(a)
                else:self.mw(a,self.r['A'])
                continue
            if o&0xc7==6:
                i=(o>>3)&7
                if i==6:a=ea();self.mw(a,self.fetch())
                else:self.setreg(i,self.fetch())
                continue
            if 0x40<=o<0x80:
                dst=(o>>3)&7;src=o&7
                a=ea() if 6 in (dst,src) else None
                v=self.mr(a) if src==6 else self.reg(src)
                if dst==6:self.mw(a,v)
                else:self.setreg(dst,v)
                continue
            if o&0xc7 in (4,5) and (o>>3)&7!=6:
                r=(o>>3)&7;v=(self.reg(r)+(1 if o&1==0 else -1))&255;self.setreg(r,v);self.flags(v);continue
            if o in [0x34,0x35]:
                a=ea();v=(self.mr(a)+(1 if o==0x34 else -1))&255;self.mw(a,v);self.flags(v);continue
            if 0x80<=o<0xc0:
                src=o&7;k=(o>>3)&7
                b=self.mr(ea()) if src==6 else self.reg(src)
                a=self.r['A'];c=int(self.c)
                v=[a+b,a+b+c,a-b,a-b-c,a&b,a^b,a|b,a-b][k]
                self.flags(v,v>255 or v<0)
                if k!=7:self.r['A']=v&255
                continue
            if o==0xcb:
                a=ea();op=self.fetch();k=op>>6;b=(op>>3)&7;v=self.mr(a)
                if k==0:self.mw(a,((v<<1)|(v>>7))&255)
                elif k==1:self.z=not(v&(1<<b))
                elif k==2:self.mw(a,v&~(1<<b))
                else:self.mw(a,v|(1<<b))
                continue
            if o==0xeb:self.r['DE'],self.r['HL']=self.r['HL'],self.r['DE'];continue
            if o==0xd9:
                for pair in P[:-1]:self.r[pair],self.alt[pair]=self.alt[pair],self.r[pair]
                continue
            if o&0xcf in [0xc1,0xc5]:
                pair=P[(o>>4)&3];pair=hl if pair=='HL' else pair
                if o&4:self.push(self.pair(pair,wd),n,int(wd))
                else:self.setpair(pair,self.pop(n,int(wd)),wd)
                continue
            if o==0xf9:self.setpair('SP',self.pair(hl,wd),wd);continue
            if o==0xe3:
                a=self.sp[int(wd)];v=self.mr(a,n);self.mw(a,self.pair(hl,wd),n);self.setpair(hl,v,wd);continue
            if o==0xed:
                op=self.fetch()
                if op in [0x56,0x5e]:self.im=1 if op==0x56 else 2;continue
                if op in [0x7d,0x7e]:self.madl=op==0x7d;continue
                if op==0xc7:self.i=self.r['HL']&0xffff;continue
                if op==0xd7:self.setpair('HL',self.i,wd);continue
                if op in [0x4d,0x45]:
                    if pref is not None:
                        marker=self.pop(1,1);assert marker in (2,3);self.adl=marker==3
                        self.pc=self.pop(3 if self.adl else 2,1)
                    else:self.pc=self.pop(n,int(wd))
                    continue
                if op==0x6d:self.mbase=self.r['A'];continue
                if op==0x6e:self.r['A']=self.mbase;continue
                if op&0xc7==0x43:
                    pair=P[(op>>4)&3];a=self.imm(ni)&mask
                    if op&8:self.setpair(pair,self.mr(a,n),wd)
                    else:self.mw(a,self.pair(pair,wd),n)
                    continue
                if op in [0x4a,0x42]:
                    a=self.pair('HL',wd);b=self.pair('BC',wd);v=a+b+int(self.c) if op==0x4a else a-b-int(self.c)
                    sign=(mask+1)>>1;result=v&mask
                    self.setpair('HL',v,wd);self.c=v>mask or v<0;self.z=result==0;self.s=bool(result&sign)
                    self.p=bool(((~(a^b) if op==0x4a else (a^b))&(a^result))&sign)
                    continue
                if op in [0xa0,0xa1,0xa8,0xa9,0xb0,0xb1,0xb8,0xb9]:
                    direction=-1 if op&8 else 1
                    while True:
                        a=self.pair('HL',wd);b=self.pair('DE',wd);c=self.pair('BC',wd);v=self.mr(a)
                        self.setpair('HL',a+direction,wd);self.setpair('BC',c-1,wd)
                        if op&1:self.flags(self.r['A']-v)
                        else:self.mw(b,v);self.setpair('DE',b+direction,wd)
                        self.p=self.pair('BC',wd)!=0 # P/V: counter is nonzero
                        if not(op&16) or self.pair('BC',wd)==0 or (op&1 and self.z):break
                    continue
                if op in [0x4c,0x5c,0x6c]:
                    pair=P[(op>>4)-4];v=self.r[pair];self.r[pair]=(v&0xff0000)|(((v>>8)&255)*(v&255));continue
                if op in [0x65,0x66]:
                    src='IX' if op==0x65 else 'IY';self.push((self.pair(src,wd)+disp())&mask,n,int(wd));continue
                lea={2:('BC','IX'),0x12:('DE','IX'),0x22:('HL','IX'),0x32:('IX','IX'),0x55:('IY','IX'),
                     3:('BC','IY'),0x13:('DE','IY'),0x23:('HL','IY'),0x54:('IX','IY'),0x33:('IY','IY')}
                if op in lea:
                    dst,src=lea[op];self.setpair(dst,self.pair(src,wd)+disp(),wd);continue
                if op in [7,0x17,0x27,0xf,0x1f,0x2f,0x36,0x37,0x3e,0x3f]:
                    a=self.pair('HL',wd);pair=P[op>>4] if op>>4<3 else ('IX' if op&1 else 'IY')
                    if op&8:self.mw(a,self.pair(pair,wd),n)
                    else:self.setpair(pair,self.mr(a,n),wd)
                    continue
                raise AssertionError(f'Unsupported ED {op:02x} at {ip:06x}')
            raise AssertionError(f'Unsupported opcode {o:02x} at {ip:06x}')
        raise AssertionError(f'timeout at {self.pc:06x}')

if __name__=='__main__':
    root=HERE if any(HERE.glob('ADL*.COM')) else HERE.parent
    files=[Path(x) for x in sys.argv[1:]] or [p for p in sorted(root.glob('ADL*.COM')) if int(p.stem[3:5])>=10]
    if not files: sys.exit('No future COM files found')
    errors=0
    for f in files:
        event={'ADL22I':'IM1','ADL22V':'IM2','ADL22N':'NMI','ADL23A':'MIXA','ADL23Z':'MIXZ'}.get(f.stem)
        c=CPU(f.read_bytes(),event)
        try: print(f.name,'PASS reference'+(' (artificial interrupt)' if event else '')+' instructions=',c.run())
        except Exception as e:errors+=1;print(f.name,'FAIL',repr(e),'PC',hex(c.pc),'messages',c.messages)
    sys.exit(bool(errors))
