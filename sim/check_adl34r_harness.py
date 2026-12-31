#!/usr/bin/env python3
"""Independent instruction-level harness checker, not RTL emulation.
Execute the actual COM bytes with ideal ISA and bank mapping, including
intentional missing mode marker, wrong-vector, bad-frame and bank-alias faults. Verify cleanup.
"""
from pathlib import Path
from itertools import product
root=Path(__file__).resolve().parents[1]
code=(root/'tests/ADL34R.COM').read_bytes()
class Model:
    def __init__(self,fault=''):
        self.fault=fault;self.mem={};self.pc=0x100;self.adl=0;self.mb=0;self.madl=0
        self.r=dict(BC=0,DE=0,HL=0,IX=0,IY=0,AF=0,SPS=0xf000,SPL=0x048abc)
        self.a=0;self.z=False;self.c=False;self.out='';self.rsts=[];self.steps=0;self.vector_writes=0
        self.put(0xf000,0x00);self.put(0xf001,0xf0) # RET terminal F000 (unused PC)
        self.initial_vector=[(i*17+0x19)&255 for i in range(64)]
        for i,v in enumerate(self.initial_vector):self.mem[i]=v
        for i,v in enumerate(code,0x100):self.put(i,v)
    def key(self,addr):
        if (addr>>16)==self.mb or (self.fault=='alias' and addr>>16==0):return 0x1000000|(addr&65535)
        return addr&0xffffff
    def get(self,addr):return self.mem.get(self.key(addr),0)
    def put(self,addr,v):
        k=self.key(addr)
        if k in range(0x1000000,0x1000040):raise AssertionError('MSX vector write')
        if k in range(64):self.vector_writes+=1
        self.mem[k]=v&255
    def fetch(self):
        v=self.get(self.pc)
        self.pc=(self.pc+1)&0xffffff if self.adl else (self.mb<<16)|((self.pc+1)&65535)
        return v
    def imm(self,n):return sum(self.fetch()<<(8*i) for i in range(n))
    def readn(self,a,n):return sum(self.get(a+i)<<(8*i) for i in range(n))
    def writen(self,a,v,n):
        for i in range(n):self.put(a+i,v>>(8*i))
    def stack(self,long):return 'SPL' if long else 'SPS'
    def push(self,v,n,long):
        r=self.stack(long);mask=0xffffff if long else 0xffff
        self.r[r]=(self.r[r]-n)&mask
        a=self.r[r] if long else (self.mb<<16)|self.r[r]
        self.writen(a,v,n)
    def pop(self,n,long):
        r=self.stack(long);a=self.r[r] if long else (self.mb<<16)|self.r[r]
        v=self.readn(a,n);self.r[r]=(self.r[r]+n)&(0xffffff if long else 0xffff);return v
    def cmp(self,b):self.z=self.a==b;self.c=self.a<b
    def assign(self,k,v,long):
        if k=='SPS':self.r[k]=v&65535
        elif long:self.r[k]=v&0xffffff
        else:self.r[k]=(self.r[k]&0xff0000)|(v&65535)
    def bdos(self):
        assert not self.adl and not self.mb and not self.madl
        c=self.r['BC']&255
        if c==9:
            ptr=self.r['DE']&65535
            while self.get(ptr)!=36:
                self.out+=chr(self.get(ptr));ptr+=1
                assert ptr<65536
        elif c==2:self.out+=chr(self.r['DE']&255)
        else:raise AssertionError(('BDOS',c))
    def rst(self,op,prefix):
        assert self.adl and self.mb==1
        self.rsts.append((self.pc,self.madl,op,prefix))
        self.push(self.pc^(1 if self.fault=='frame' else 0),3,True)
        if prefix is not None or (self.madl and self.fault!='no_marker'):
            self.push(3,1,True)
        self.pc=(op&0x38)^(8 if self.fault=='vector' else 0)
    def step(self):
        self.steps+=1
        assert self.steps<100000
        old=self.pc;op=self.fetch();prefix=None
        if op in (0x40,0x49,0x52,0x5b):prefix=op;op=self.fetch()
        dl=self.adl if prefix is None else bool(prefix&8)
        il=self.adl if prefix is None else bool(prefix&16)
        dn=3 if dl else 2;inn=3 if il else 2
        def dest():
            v=self.imm(inn)
            return v if il else (self.mb<<16)|v
        if op in (0xf3,0xfb):return
        if op in (0xdd,0xfd):
            pg=op;k='IX' if op==0xdd else 'IY';op=self.fetch()
            if op==0x21:self.assign(k,self.imm(inn),dl)
            elif op==0xe5:self.push(self.r[k],dn,dl)
            elif op==0xe1:self.assign(k,self.pop(dn,dl),dl)
            else:raise AssertionError(('DD/FD',hex(old),hex(op)))
        elif op==0xed:
            op=self.fetch()
            if op==0x6d:self.mb=self.a
            elif op==0x6e:self.a=self.mb
            elif op==0x7d:self.madl=1
            elif op==0x7e:self.madl=0
            elif op==0x73:self.writen(dest(),self.r[self.stack(dl)],dn)
            elif op==0x7b:self.assign(self.stack(dl),self.readn(dest(),dn),dl)
            elif op==0xb0:
                n=self.r['BC']& (0xffffff if dl else 0xffff)
                assert n<0x8000
                for _ in range(n):
                    self.put(self.r['DE'],self.get(self.r['HL']))
                    self.r['DE']+=1;self.r['HL']+=1
                self.r['BC']=0
            else:raise AssertionError(('ED',hex(old),hex(op)))
        elif op&0xc7==0xc7:self.rst(op,prefix)
        elif op in (0x01,0x11,0x21,0x31):
            k={1:'BC',0x11:'DE',0x21:'HL',0x31:self.stack(dl)}[op]
            self.assign(k,self.imm(inn),dl)
        elif op==0x3e:self.a=self.fetch()
        elif op in (0x06,0x0e,0x1e):
            k={'06':'BC','0e':'BC','1e':'DE'}[f'{op:02x}'];b=self.fetch();shift=8 if op==6 else 0
            self.r[k]=(self.r[k]&~(255<<shift))|(b<<shift)
        elif op==0x3a:self.a=self.get(dest())
        elif op==0x32:self.put(dest(),self.a)
        elif op==0x22:self.writen(dest(),self.r['HL'],dn)
        elif op==0x7c:self.a=self.r['HL']>>8&255
        elif op==0x7d:self.a=self.r['HL']&255
        elif op==0x47:self.r['BC']=(self.r['BC']&~0xff00)|(self.a<<8)
        elif op==0x5f:self.r['DE']=(self.r['DE']&~255)|self.a
        elif op==0xfe:self.cmp(self.fetch())
        elif op==0xb8:self.cmp(self.r['BC']>>8&255)
        elif op==0xbc:self.cmp(self.r['HL']>>8&255)
        elif op==0xbd:self.cmp(self.r['HL']&255)
        elif op==0xb7:self.z=self.a==0;self.c=False
        elif op==0x3c:self.a=(self.a+1)&255;self.z=self.a==0
        elif op==0xe6:self.a&=self.fetch();self.z=self.a==0;self.c=False
        elif op==0xc6:self.a=(self.a+self.fetch())&255;self.z=self.a==0
        elif op==0x0f:self.a=(self.a>>1)|((self.a&1)<<7)
        elif op==0x38:
            x=self.fetch()
            if self.c:self.pc=(self.mb<<16)|((self.pc+(x if x<128 else x-256))&65535)
        elif op in (0xc3,0xc2,0xca):
            v=dest()
            if op==0xc3 or (op==0xc2 and not self.z) or (op==0xca and self.z):
                if v==5:self.bdos();self.pc=self.pop(2,False)
                else:
                    if prefix is not None:self.adl=int(dl)
                    self.pc=v if self.adl else (self.mb<<16)|(v&65535)
        elif op==0xcd:
            v=dest()
            if v==5:self.bdos()
            else:self.push(self.pc,dn,dl);self.pc=v
        elif op==0xc9:
            if prefix is not None and dl:
                marker=self.pop(1,True);assert marker==3
                self.pc=self.pop(3,True);self.adl=1
            else:self.pc=self.pop(dn,dl)
        else:raise AssertionError(('unknown',hex(old),hex(op),self.adl))
    def run(self):
        while self.pc!=0xf000:self.step()
        assert not self.adl and not self.madl and not self.mb
        assert self.r['SPL']==0x048abc and self.r['SPS']==0xf002
        assert [self.mem[i] for i in range(64)]==self.initial_vector
        return self.out
for fault,want,count in [('', 'ADL34R PASS',32),('no_marker','ADL34R FAIL CASE=02',2),
                          ('frame','ADL34R FAIL CASE=01',1),('vector','ADL34R FAIL CASE=01',1),
                          ('alias','ADL34R FAIL CASE=F2',0)]:
    m=Model(fault)
    o=m.run();assert want in o,(fault,o)
    assert len(m.rsts)==count,(fault,m.rsts)
    if fault=='alias':assert m.vector_writes==0
    else:assert m.vector_writes==112 # 8*6 install + 64 restore
    print('PASS model harness',fault or 'normal',':',want,'RSTs',count,'steps',m.steps)
