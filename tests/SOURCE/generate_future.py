#!/usr/bin/env python3
"""Staged eZ80 ADL acceptance COMs. Do not run on incomplete CPU versions."""
from generate_adl09 import Program

class Test(Program):
    def __init__(self,name):
        super().__init__(name); self.n=0; self.start()
    def begin(self,tag):
        self.n+=1; self.enter(f'step{self.n}'); self.comment(tag)
    def verify(self,value,tag):
        self.leave(f'check{self.n}');self.check(value,tag)
    restore_alt=False
    def leave(self,label):
        self.db(0x40,0xc3);self.addr(label);self.lab(label)
    def finish(self):
        def restore():
            if self.restore_alt:self.db(0xd9,0xe1,0xd1,0xc1,0xd9)
            self.db(0xfb)
        restore();self.puts('passmsg');self.db(0xc3);self.addr('done')
        for label in self.failures:
            self.lab('fail_'+label);restore();self.puts('msg_'+label);self.db(0xc3);self.addr('done')
        self.lab('done');self.db(0xfd,0xe1,0xdd,0xe1,0xc9)
        self.text('startmsg',self.name+' START');self.text('passmsg',self.name+' PASS')
        for label in self.failures:self.text('msg_'+label,self.name+' FAIL '+label)
        self.write()
    def pair(self,r,a):
        if r in ('IX','IY'): self.idx(0xdd if r=='IX' else 0xfd,a)
        else: self.db({'BC':1,'DE':0x11,'HL':0x21,'SP':0x31}[r],a&255,(a>>8)&255,(a>>16)&255)
    def readptr(self,r,d=0):
        if r in ('IX','IY'): self.ixdisp(0xdd if r=='IX' else 0xfd,0x7e,d)
        else: self.db({'BC':0x0a,'DE':0x1a,'HL':0x7e}[r])
    def memop(self,r,op,d=0):
        if r in ('IX','IY'): self.ixdisp(0xdd if r=='IX' else 0xfd,op,d)
        else: self.db(op)
    def readabs(self,a): self.imm(0xa5); self.absolute(0x3a,a)
    def get_byte(self,a,v,tag):
        self.begin(tag); self.readabs(a); self.verify(v,tag)
    def put_code(self,a,code):
        for i,b in enumerate(code): self.store(a+i,b)
    def jp24(self,a): self.db(0xc3,a&255,(a>>8)&255,(a>>16)&255)
    def private_return(self,a,label):
        for i,b in enumerate([0x40,0xc3]): self.store(a+i,b)
        # Store a relocated Z80 return address using its two bytes in code.
        self.db(0x3e); off=len(self.code); self.code.append(0); self.lines.append('    db LOW '+label)
        self.bytefix.append((off,label,0)); self.absolute(0x32,a+2)
        self.db(0x3e); off=len(self.code); self.code.append(0); self.lines.append('    db HIGH '+label)
        self.bytefix.append((off,label,1)); self.absolute(0x32,a+3)
    bytefix=None
    def write(self):
        if self.bytefix:
            for off,label,shift in self.bytefix: self.code[off]=(self.labels[label]>>(8*shift))&255
        super().write()

# Candidate stage 10: ordinary byte transfers (not just accumulator).
def ld8():
    p=Test('ADL10')
    for pair,base,d in [('HL',0x028180,0),('IX',0x01ffff,1),('IY',0x030000,-1)]:
        a=base+d
        for r,idx in [('B',0),('C',1),('D',2),('E',3),('H',4),('L',5)]:
            tag=f'{pair}_{r}'
            value=0x30+idx
            p.begin(tag+'_READ'); p.store(a,value); p.pair(pair,base)
            p.memop(pair,0x46+8*idx,d); p.imm(0xa5); p.db(0x78+idx)
            p.verify(value,tag+'_READ')
            p.begin(tag+'_WRITE'); p.store(a,0x9a); p.pair(pair,base)
            if pair=='HL' and r in ('H','L'):
                # H/L are part of the HL pointer; their value is fixed by base.
                value=(base>>8)&255 if r=='H' else base&255
            else:
                value=0x60+idx; p.db(0x06+8*idx,value)
            p.memop(pair,0x70+idx,d); p.readabs(a); p.verify(value,tag+'_WRITE')
        p.begin(pair+'_IMM'); p.store(a,0x9a); p.pair(pair,base)
        p.memop(pair,0x36,d); p.db(0x5a); p.readabs(a); p.verify(0x5a,pair+'_IMM')
    p.finish()

# INC/DEC 24-bit, carry & borrow into upper register byte.
def incdec():
    p=Test('ADL11')
    for pair,inc,dec in [('BC',0x03,0x0b),('DE',0x13,0x1b),('HL',0x23,0x2b),('IX',0x23,0x2b),('IY',0x23,0x2b)]:
        for base,target,op,tag in [(0x01ffff,0x020000,inc,'INC'),(0x020000,0x01ffff,dec,'DEC')]:
            label=pair+'_'+tag; p.begin(label); p.store(target,0x6d); p.store((base&0xff0000)|(target&0xffff),0x93)
            p.pair(pair,base)
            if pair in ('IX','IY'): p.db(0xdd if pair=='IX' else 0xfd)
            p.db(op); p.imm(0xa5); p.readptr(pair);p.verify(0x6d,label)
    p.finish()

def add24():
    p=Test('ADL11A')
    for pair,pfx in [('HL',None),('IX',0xdd),('IY',0xfd)]:
        for src,op in [('BC',0x09),('DE',0x19)]:
            tag=f'{pair}_ADD_{src}';p.begin(tag);p.store(0x030100,0x57);p.store(0x010100,0x92);p.store(0x020100,0x93)
            p.pair(pair,0x01ff00);p.pair(src,0x010200)
            if pfx:p.db(pfx)
            p.db(op);p.imm(0xa5);p.readptr(pair);p.verify(0x57,tag)
    # ADC/SBC through the 16-bit boundary (carry and borrow).
    for tag,base,src,flag,op,target in [('ADC',0x01ffff,0,0x37,0x4a,0x020000),('SBC',0x020000,0,0x37,0x42,0x01ffff)]:
        p.begin(tag);p.store(target,0x68);p.store((base&0xff0000)|(target&0xffff),0x99)
        p.pair('HL',base);p.pair('BC',src);p.db(flag,0xed,op);p.imm(0xa5);p.readptr('HL');p.verify(0x68,tag)
    p.finish()

# Three-byte absolute transfers, including a 64K crossing.
def absrr():
    p=Test('ADL12')
    forms=[('BC',[0xed,0x43],[0xed,0x4b]),('DE',[0xed,0x53],[0xed,0x5b]),('HL',[0x22],[0x2a]),('IX',[0xdd,0x22],[0xdd,0x2a]),('IY',[0xfd,0x22],[0xfd,0x2a])]
    a=0x01ffff; bytes_=[0x80,0x91,0x02]
    for r,st,ld in forms:
        p.begin(r+'_ST')
        for i in range(-1,4):p.store(a+i,0xa8)
        p.pair(r,0x029180);p.db(*st,0xff,0xff,1);p.readabs(a);p.verify(bytes_[0],r+'_ST_LO')
        for i in [1,2]:p.get_byte(a+i,bytes_[i],r+'_ST_'+str(i))
        p.get_byte(a-1,0xa8,r+'_PRE');p.get_byte(a+3,0xa8,r+'_POST')
        p.begin(r+'_LD');p.store(0x029180,0x65);p.store(0x019180,0x92);p.store(0x039180,0x94)
        for i,b in enumerate(bytes_):p.store(a+i,b)
        p.pair(r,0x039080);p.db(*ld,0xff,0xff,1);p.imm(0xa5);p.readptr(r);p.verify(0x65,r+'_LD')
    p.finish()

# ALU and read-modify-write separate from CB page.
def alu8():
    p=Test('ADL13')
    for pair,base,d in [('HL',0x02ff80,0),('IX',0x01ffff,1),('IY',0x030000,-1)]:
        a=base+d
        for tag,opcode,v,b,expected,carry in [('ADD',0x86,0x36,0x12,0x48,0),('ADC',0x8e,0x36,0x12,0x49,1),('SUB',0x96,0x36,0x12,0x24,0),('SBC',0x9e,0x36,0x12,0x23,1),('AND',0xa6,0x36,0x12,0x12,0),('XOR',0xae,0x36,0x12,0x24,0),('OR',0xb6,0x36,0x12,0x36,0)]:
            name=pair+'_'+tag;p.begin(name);p.store(a,b);p.pair(pair,base)
            p.imm(v);p.db(0x37 if carry else 0xb7);p.memop(pair,opcode,d);p.verify(expected,name)
        name=pair+'_CP';p.begin(name);p.store(a,0x55);p.pair(pair,base);p.imm(0x55);p.memop(pair,0xbe,d);p.leave('cpcheck'+pair)
        p.db(0xc2);p.addr('fail_'+name);p.failures.append(name)
        for tag,opcode,init,value in [('INC',0x34,0x7f,0x80),('DEC',0x35,0x80,0x7f)]:
            name=pair+'_'+tag;p.begin(name);p.store(a,init);p.pair(pair,base);p.memop(pair,opcode,d);p.readabs(a);p.verify(value,name)
    p.finish()

def cb8():
    p=Test('ADL13B')
    for pair,base,d in [('HL',0x028080,0),('IX',0x01ffff,1),('IY',0x030000,-1)]:
        a=base+d
        def cb(op):
            if pair=='HL':p.db(0xcb,op)
            else:p.db(0xdd if pair=='IX' else 0xfd,0xcb,d&255,op)
        for tag,op,v,w in [('RLC',0x06,0x81,0x03),('SET3',0xde,0x00,0x08),('RES3',0x9e,0xff,0xf7)]:
            name=pair+'_'+tag;p.begin(name);p.store(a,v);p.pair(pair,base);cb(op);p.readabs(a);p.verify(w,name)
        name=pair+'_BIT';p.begin(name);p.store(a,0x08);p.pair(pair,base);cb(0x5e);p.leave('bitcheck'+pair);p.db(0xca);p.addr('fail_'+name);p.failures.append(name)
    p.finish()

# EX DE,HL and EXX, preserving original 16-bit alternate BC/DE/HL for DOS.
def exchange():
    p=Test('ADL14');p.restore_alt=True;p.db(0xd9,0xc5,0xd5,0xe5,0xd9)
    p.begin('DEHL');p.store(0x028200,0x58);p.store(0x018200,0x93);p.pair('DE',0x028200);p.pair('HL',0x018200);p.db(0xeb);p.imm(0xa5);p.readptr('HL');p.verify(0x58,'EX_DEHL')
    p.begin('DEHL2');p.imm(0xa5);p.readptr('DE');p.verify(0x93,'EX_HLDE')
    # EXX upper-byte checks for each pair, main and alternate. Restore bank on
    # each segment before returning short; restore original short alternate
    # register contents before any final BDOS call.
    for r in ('BC','DE','HL'):
        p.begin(r+'_EXX');p.store(0x028280,0x69);p.store(0x018280,0x96);p.pair(r,0x018280)
        p.db(0xd9);p.pair(r,0x028280);p.db(0xd9)
        p.imm(0xa5);p.readptr(r);p.verify(0x96,r+'_EXX_MAIN')
        p.begin(r+'_EXX2');p.db(0xd9);p.imm(0xa5);p.readptr(r);p.db(0xd9);p.verify(0x69,r+'_EXX_ALT')
    p.finish()

# Long stack uses private RAM; short DOS SPS must remain unchanged.
def stack():
    p=Test('ADL15')
    for r,push in [('BC',[0xc5]),('DE',[0xd5]),('HL',[0xe5]),('IX',[0xdd,0xe5]),('IY',[0xfd,0xe5])]:
        p.begin(r+'_PUSH')
        for i in range(5):p.store(0x01fffe+i,0xa8)
        p.pair('SP',0x020002);p.pair(r,0x029180);p.db(*push);p.readabs(0x01ffff);p.verify(0x80,r+'_PUSH_LO')
        p.get_byte(0x020000,0x91,r+'_PUSH_HI');p.get_byte(0x020001,2,r+'_PUSH_U')
        p.get_byte(0x01fffe,0xa8,r+'_PUSH_PRE');p.get_byte(0x020002,0xa8,r+'_PUSH_POST')
        p.begin(r+'_POP');p.store(0x029180,0x62);p.pair('BC',0x019000);p.db(0xc1);p.imm(0xa5);p.readptr('BC');p.verify(0x62,r+'_POP')
    # Exercise every POP destination, not only BC.
    for r,pop in [('DE',[0xd1]),('HL',[0xe1]),('IX',[0xdd,0xe1]),('IY',[0xfd,0xe1])]:
        p.begin(r+'_POP_DIRECT');p.pair('SP',0x01ffff)
        for i,v in enumerate([0x80,0x91,2]):p.store(0x01ffff+i,v)
        p.store(0x029180,0x87);p.pair(r,0x019000);p.db(*pop);p.imm(0xa5);p.readptr(r);p.verify(0x87,r+'_POP_DIRECT')
    p.finish()

# JP conditional and JP (HL/IX/IY), to private RAM and back.
def jumps():
    p=Test('ADL16J');p.bytefix=[]
    for name,op in [('JP_Z',0xca),('JP_NC',0xd2),('JP_PE',0xea),('JP_P',0xf2)]:
        p.begin(name);a=0x028000;p.put_code(a,[0x3e,0x66]);p.private_return(a+2,'ok_'+name)
        p.db(0xaf,op,a&255,(a>>8)&255,(a>>16)&255);p.imm(0x00)
        p.db(0x40,0xc3);p.addr('ok_'+name);p.lab('ok_'+name);p.check(0x66,name)
    for name,op in [('NZ',0xc2),('C',0xda),('PO',0xe2),('M',0xfa)]:
        p.begin('JP_'+name);a=0x028000;p.put_code(a,[0x3e,0x00]);p.private_return(a+2,'ok_'+name)
        p.db(0xaf,op,a&255,(a>>8)&255,(a>>16)&255);p.imm(0x77)
        p.db(0x40,0xc3);p.addr('ok_'+name);p.lab('ok_'+name);p.check(0x77,'JP_'+name)
    for pair in ['HL','IX','IY']:
        p.begin('JP_'+pair);a=0x028000;p.put_code(a,[0x3e,0x68]);p.private_return(a+2,'ok_'+pair)
        p.pair(pair,a)
        if pair!='HL':p.db(0xdd if pair=='IX' else 0xfd)
        p.db(0xe9);p.lab('ok_'+pair);p.check(0x68,'JP_'+pair)
    p.finish()

# Relative jumps crossing a 64K PC boundary.
def relative():
    p=Test('ADL16R');p.bytefix=[]
    for tag,start,target,d in [('JR_PLUS',0x01fffc,0x020000,2),('JR_MINUS',0x020001,0x01fffb,-8)]:
        p.begin(tag);p.put_code(start,[0x18,d&255]);p.put_code(target,[0x3e,0x6a]);p.private_return(target+2,'ok_'+tag)
        p.jp24(start);p.lab('ok_'+tag);p.check(0x6a,tag)
    p.finish()

# CALL + RET from nonzero PC bank; SPL crossing checks exact return address.
def calls():
    p=Test('ADL16C');p.bytefix=[]
    p.begin('CALL_RET')
    a=0x018000;target=0x028000
    p.put_code(a,[0x31,2,0,3,0xcd,0,0x80,2])
    p.private_return(a+8,'ok_call')
    p.put_code(target,[0x3e,0x6d,0xc9]);p.jp24(a)
    p.lab('ok_call');p.check(0x6d,'CALL_RET')
    for i,b in enumerate([8,0x80,1]):p.get_byte(0x02ffff+i,b,'RETADDR_'+str(i))
    p.finish()

# Block transfer through both source and destination bank boundaries.
def block():
    p=Test('ADL17')
    for tag,op,src,dst,direction in [('LDIR',0xb0,0x01fffe,0x03fffe,1),('LDDR',0xb8,0x020001,0x040001,-1)]:
        p.begin(tag)
        for i,v in enumerate([0x61,0x62,0x63,0x64]):
            p.store(src+i*direction,v);p.store(dst+i*direction,0xa8)
        p.store(dst-direction,0x98);p.store(dst+4*direction,0x99)
        p.pair('HL',src);p.pair('DE',dst);p.pair('BC',4);p.db(0xed,op)
        p.readabs(dst);p.verify(0x61,tag+'_0')
        for i,v in enumerate([0x62,0x63,0x64],1):p.get_byte(dst+i*direction,v,tag+'_'+str(i))
        p.get_byte(dst-direction,0x98,tag+'_PRE');p.get_byte(dst+4*direction,0x99,tag+'_POST')
    p.finish()

# eZ80 extended LEA and PEA. LEA pre-test uses existing 24-bit pointer loads.
def lea():
    p=Test('ADL18')
    for src,base,d,target,forms in [('IX',0x01ffff,1,0x020000,[('BC',0x02),('DE',0x12),('HL',0x22),('IX',0x32),('IY',0x55)]),
                                   ('IY',0x030000,-1,0x02ffff,[('BC',0x03),('DE',0x13),('HL',0x23),('IX',0x54),('IY',0x33)])]:
        for dst,op in forms:
            tag=f'LEA_{dst}_{src}';p.begin(tag);p.store(target,0x74);p.store((base&0xff0000)|(target&0xffff),0x98);p.pair(src,base);p.db(0xed,op,d&255);p.imm(0xa5);p.readptr(dst);p.verify(0x74,tag)
    p.finish()

def pea():
    p=Test('ADL18P')
    for src,base,d,target,op in [('IX',0x01ffff,1,0x020000,0x65),('IY',0x030000,-1,0x02ffff,0x66)]:
        tag='PEA_'+src;p.begin(tag);p.pair('SP',0x040002);p.store(target,0x6b);p.pair(src,base);p.db(0xed,op,d&255,0xe1);p.imm(0xa5);p.readptr('HL');p.verify(0x6b,tag)
    p.finish()

def mlt():
    p=Test('ADL18M')
    for pair,op,hi,lo in [('BC',0x4c,0x78,0x79),('DE',0x5c,0x7a,0x7b),('HL',0x6c,0x7c,0x7d)]:
        for n,reg,expected in [('H',hi,0x00),('L',lo,0x2a)]:
            tag='MLT_'+pair+'_'+n;p.begin(tag);p.pair(pair,0x010607);p.db(0xed,op,reg);p.verify(expected,tag)
    p.finish()

# SPL transfer and EX (SP),rr (requires long stack AND long abs transfers).
def stackex():
    p=Test('ADL15X')
    for r,pfx in [('HL',None),('IX',0xdd),('IY',0xfd)]:
        tag='SP_'+r;p.begin(tag);p.pair(r,0x030002)
        if pfx:p.db(pfx)
        p.db(0xf9);p.db(0xed,0x73,0x00,0x80,4);p.readabs(0x048002);p.verify(3,tag)
        p.get_byte(0x048000,2,tag+'_LO');p.get_byte(0x048001,0,tag+'_HI')
        tag='EX_'+r;p.begin(tag);p.pair('SP',0x02ffff)
        for i,v in enumerate([0x80,0x90,2]):p.store(0x02ffff+i,v)
        p.store(0x029080,0x6e);p.pair(r,0x019180)
        if pfx:p.db(pfx)
        p.db(0xe3);p.imm(0xa5);p.readptr(r);p.verify(0x6e,tag+'_REG')
        for i,v in enumerate([0x80,0x91,1]):p.get_byte(0x02ffff+i,v,tag+'_MEM'+str(i))
    p.begin('LD_SP_ABS');p.put_code(0x048000,[0x02,0,3]);p.db(0xed,0x7b,0,0x80,4)
    p.pair('HL',0x029180);p.db(0xe5);p.readabs(0x030001);p.verify(2,'LD_SP_ABS')
    p.finish()

# 24-bit BC counter, CPIR/CPDR across boundary, flags and resulting pointer.
def blockcompare():
    p=Test('ADL17C')
    for tag,op,src,d in [('CPIR',0xb1,0x01ffff,1),('CPDR',0xb9,0x020000,-1)]:
        p.begin(tag);p.store(src,0x11);p.store(src+d,0x55);p.store(src+2*d,0x79)
        p.pair('HL',src);p.pair('BC',3);p.imm(0x55);p.db(0xed,op)
        p.leave('cmp_'+tag);p.db(0xc2);p.addr('fail_'+tag+'_Z');p.failures.append(tag+'_Z')
        p.begin(tag+'_HL');p.readptr('HL');p.verify(0x79,tag+'_HL')
        p.begin(tag+'_BC');p.db(0xed,0x43,0,0x80,4);p.readabs(0x048000);p.verify(1,tag+'_BC')
        p.get_byte(0x048002,0,tag+'_BCU')
    p.begin('LDI_BCU');p.store(0x01ffff,0x5d);p.pair('HL',0x01ffff);p.pair('DE',0x03ffff);p.pair('BC',0x010000);p.db(0xed,0xa0,0xed,0x43,0,0x80,4)
    p.readabs(0x048000);p.verify(0xff,'BC_LO');p.get_byte(0x048001,0xff,'BC_HI');p.get_byte(0x048002,0,'BC_U');p.get_byte(0x03ffff,0x5d,'LDI_DATA')
    p.finish()

# eZ80 extended three-byte register-indirect transfers (BC, DE, HL).
def indirectrr():
    p=Test('ADL19')
    for ptr,base,d in [('HL',0x01ffff,0),('IX',0x020000,-1),('IY',0x01fffe,1)]:
        addr=base+d
        def op(code):
            if ptr=='HL':p.db(0xed,code)
            else:p.db(0xdd if ptr=='IX' else 0xfd,code,d&255)
        for r,i in [('BC',0),('DE',1),('HL',2)]:
            tag=ptr+'_'+r
            p.begin(tag+'_ST')
            for k in range(-1,4):p.store(addr+k,0x98)
            value=base if ptr==r else 0x029180
            p.pair(ptr,base)
            if ptr!=r:p.pair(r,value)
            op(0x0f+16*i);p.readabs(addr);p.verify(value&255,tag+'_ST0')
            p.get_byte(addr+1,(value>>8)&255,tag+'_ST1');p.get_byte(addr+2,value>>16,tag+'_ST2');p.get_byte(addr+3,0x98,tag+'_POST')
            p.begin(tag+'_LD')
            p.put_code(addr,[0x80,0x91,2]);p.store(0x029180,0x63)
            if ptr!=r:p.pair(r,0x019000)
            p.pair(ptr,base);op(0x07+16*i);p.imm(0xa5);p.readptr(r);p.verify(0x63,tag+'_LD')
    p.finish()

# All immediate length prefixes for LD HL,nn, with undefined short upper
# bytes deliberately not inspected. .LIS zero-extends the 16-bit operand.
def suffix():
    p=Test('ADL20S')
    p.begin('LIS');p.pair('HL',0x028180);p.db(0x49,0x21,0x34,0x12);p.db(0x22,0,0x80,4);p.readabs(0x048002);p.verify(0,'LIS_U')
    p.get_byte(0x048000,0x34,'LIS_LO');p.get_byte(0x048001,0x12,'LIS_H')
    p.begin('LIL');p.db(0x5b,0x21,0x78,0x56,3);p.db(0x22,0,0x80,4);p.readabs(0x048002);p.verify(3,'LIL_U')
    p.get_byte(0x048000,0x78,'LIL_LO');p.get_byte(0x048001,0x56,'LIL_H')
    for tag,code in [('SIS',[0x40,0x21,0x34,0x12]),('SIL',[0x52,0x21,0x34,0x12,0x99])]:
        p.begin(tag);p.db(*code,0x7c);p.verify(0x12,tag+'_HI')
        p.begin(tag+'_LOW');p.db(0x7d);p.verify(0x34,tag+'_LO')
    p.finish()

# Standard mixed CALL.SIL / CALL.LIS and RET.L; mode markers on SPL.
def mixedcall():
    p=Test('ADL20C');p.bytefix=[]
    p.begin('Z80_TO_ADL');p.pair('SP',0x030002);p.put_code(0x028000,[0x3e,0x67,0x5b,0xc9])
    p.leave('mix_z80');p.db(0xf3,0x52,0xcd,0,0x80,2);p.lab('z80_return');p.check(0x67,'Z80_TO_ADL')
    p.get_byte(0x02ffff,2,'Z80_MARKER')
    p.begin('ADL_TO_Z80');a=0x018000
    p.put_code(a,[0x31,2,0,3,0x49,0xcd])
    for i in range(2):
        p.db(0x3e);off=len(p.code);p.code.append(0);p.lines.append('    db '+('LOW' if i==0 else 'HIGH')+' short_sub')
        p.bytefix.append((off,'short_sub',i));p.absolute(0x32,a+6+i)
    p.private_return(a+8,'adl_return');p.jp24(a)
    p.lab('short_sub');p.db(0x3e,0x68,0x49,0xc9)
    p.lab('adl_return');p.check(0x68,'ADL_TO_Z80')
    p.get_byte(0x030000,3,'ADL_MARKER');p.get_byte(0x030001,1,'ADL_RET_U')
    p.finish()

# ADC/SBC flags refer to the complete 24-bit result; tests use Z80 conditional
# branches after JP.SIS (which must not change arithmetic flags).
def flags24():
    p=Test('ADL11F')
    cases=[('ZERO',0xffffff,0x4a,0,[0xc2,0xd2,0xfa,0xea]),
           ('POSOV',0x7fffff,0x4a,0x800000,[0xca,0xda,0xf2,0xe2]),
           ('NEGOV',0x800000,0x42,0x7fffff,[0xca,0xda,0xfa,0xe2]),
           ('BORROW',0,0x42,0xffffff,[0xca,0xd2,0xf2,0xea])]
    for tag,start,op,value,badops in cases:
        p.begin(tag);p.pair('HL',start);p.pair('BC',0);p.db(0x37,0xed,op,0x22,0,0x80,4);p.leave('flags_'+tag)
        for i,bad in enumerate(badops):
            name=tag+'_FLAG'+str(i);p.db(bad);p.addr('fail_'+name);p.failures.append(name)
        p.begin(tag+'_RESULT');p.readabs(0x048000);p.verify(value&255,tag+'_LO')
        p.get_byte(0x048001,(value>>8)&255,tag+'_HI');p.get_byte(0x048002,value>>16,tag+'_U')
    p.finish()

def conditionalcalls():
    p=Test('ADL16F');p.bytefix=[]
    p.begin('CALL_CC_RET_CC')
    a=0x018000;target=0x028000;wrong=0x028020
    # LD SPL,030002; XOR A (Z=1); CALL Z,target; CALL NZ,wrong
    p.put_code(a,[0x31,2,0,3,0xaf,0xcc,0,0x80,2,0xc4,0x20,0x80,2])
    # In callee RET NZ not taken, RET Z taken. LD A does not change flags.
    p.put_code(target,[0xc0,0x3e,0x65,0xc8])
    p.put_code(wrong,[0x3e,0x00,0xc9]);p.private_return(a+13,'ok_cc');p.jp24(a)
    p.lab('ok_cc');p.check(0x65,'CALL_CC_RET_CC')
    p.finish()

# ADL native RST. Bank 00 is private RAM only with MBASE=FF.
# Never write the vectors unless LD A,MB confirms that value.
def restart():
    p=Test('ADL21R');p.bytefix=[]
    for vec in range(0,0x40,8):
        tag=f'RST_{vec:02X}';p.begin(tag);a=0x018000;value=0x60+vec//8
        fail=a+0x60
        code=[0x31,2,0,3,0x3e,0xff,0xed,0x6d,0xed,0x6e,0xfe,0xff,0xc2,fail&255,(fail>>8)&255,fail>>16,0xed,0x7e]
        for i,v in enumerate([0x3e,value,0xc9]):
            code.extend([0x3e,v,0x32,vec+i,0,0])
        code.append(0xc7+vec);ret=a+len(code)
        code.extend([0x47,0xaf,0xed,0x6d,0x78])
        p.put_code(a,code);p.private_return(a+len(code),'ok_'+tag)
        p.put_code(fail,[0xaf,0xed,0x6d,0x3e,0]);p.private_return(fail+5,'ok_'+tag)
        p.jp24(a);p.lab('ok_'+tag);p.check(value,tag)
        for i,v in enumerate([ret&255,(ret>>8)&255,ret>>16]):p.get_byte(0x02ffff+i,v,tag+'_RET'+str(i))
    p.finish()

# Optional late-stage interrupt tests: native ADL, MADL=0. Real VDP INT
# required for I/V; N requires an external NMI edge. No HALT: bounded polling.
# No MSX page-zero writes: MBASE=FF is checked first, with full restore.
def interrupt_test(mode):
    names={'IM1':'ADL22I','IM2':'ADL22V','NMI':'ADL22N','MIXA':'ADL23A'}
    p=Test(names[mode]);p.bytefix=[];p.begin(mode)
    a=0x018000;wait=0x0180a0;guard_fail=0x0180f0;flag=0x018300
    handler=0x010101 if mode=='IM2' else 0x018100
    p.store(flag,0)
    def longbytes(v):return [v&255,(v>>8)&255,v>>16]
    if mode=='IM2':
        # Every possible 8-bit bus vector resolves to 010101h, including FF.
        for i in range(258):p.store(0x048000+i,1)
    irqhandler=[0xf3,0x08] # DI; EX AF,AF'
    if mode!='NMI':irqhandler.extend([0xdb,0x99]) # acknowledge MSX VDP status0
    irqhandler.extend([0x3e,0x6d,0x32,*longbytes(flag),0x08])
    if mode=='MIXA':irqhandler.append(0x5b)
    irqhandler.extend([0xed,0x45 if mode=='NMI' else 0x4d])
    p.put_code(handler,irqhandler)
    setup=[0x31,2,0,3,0x3e,0xff,0xed,0x6d,0xed,0x6e,0xfe,0xff,0xc2,*longbytes(guard_fail),0xed,0x7d if mode=='MIXA' else 0x7e]
    if mode=='IM2':
        setup.extend([0xed,0xd7,0x22,0,0x82,4,0x21,0x80,4,0,0xed,0xc7,0xed,0x5e])
    else:
        vec=0x66 if mode=='NMI' else 0x38
        for i,v in enumerate([0xc3,*longbytes(handler)]):setup.extend([0x3e,v,0x32,vec+i,0,0])
        setup.extend([0xed,0x56])
    if mode!='NMI':setup.append(0xfb)
    setup.extend([0xc3,*longbytes(wait)])
    assert a+len(setup)<wait;p.put_code(a,setup)
    # bounded outer loop count; longer NMI window if manually triggered.
    loop=[0x16,8 if mode=='NMI' else 2];outer=len(loop)
    loop.extend([1,0xff,0xff,0]);inner=len(loop)
    loop.extend([0x3a,*longbytes(flag),0xb7,0x20,0]);foundfix=len(loop)-1
    loop.extend([0x0b,0x78,0xb1,0x20,0]);loop[-1]=(inner-len(loop))&255
    loop.extend([0x15,0x20,0]);loop[-1]=(outer-len(loop))&255
    loop.extend([0x3e,0]);found=len(loop);loop[foundfix]=(found-foundfix-1)&255
    loop.extend([0xf3,0x47])
    if mode=='IM2':loop.extend([0x2a,0,0x82,4,0xed,0xc7])
    loop.extend([0xed,0x56,0xed,0x7e,0xaf,0xed,0x6d,0x78])
    assert wait+len(loop)+4<guard_fail;p.put_code(wait,loop);p.private_return(wait+len(loop),'ok_irq')
    p.put_code(guard_fail,[0xf3,0xed,0x7e,0xaf,0xed,0x6d,0x3e,0]);p.private_return(guard_fail+8,'ok_irq')
    p.jp24(a);p.lab('ok_irq');p.check(0x6d,mode+'_EVENT')
    if mode=='MIXA':p.get_byte(0x02fffe,3,'MADL_MARKER3')
    p.finish()

# MADL=1 interrupt from Z80 mode. MBASE=FF keeps the MSX view active for
# short code while ADL ISR vector 000038 resides in private RAM.
def mixed_irq_z80():
    p=Test('ADL23Z');p.bytefix=[];p.begin('MIXZ')
    a=0x018000;cleanup=0x0180c0;fail=0x0180f0;handler=0x018100;flag=0x018300
    p.store(flag,0)
    p.put_code(handler,[0xf3,0x08,0xdb,0x99,0x3e,0x6d,0x32,0,0x83,1,0x08,0x5b,0xed,0x4d])
    code=[0x31,2,0,3,0x3e,0xff,0xed,0x6d,0xed,0x6e,0xfe,0xff,0xc2,fail&255,(fail>>8)&255,fail>>16,0xed,0x7d,0xed,0x56]
    for i,v in enumerate([0xc3,0,0x81,1]):code.extend([0x3e,v,0x32,0x38+i,0,0])
    p.put_code(a,code);p.private_return(a+len(code),'z_wait')
    p.put_code(cleanup,[0xf3,0xed,0x7e,0xaf,0xed,0x6d,0x78]);p.private_return(cleanup+7,'ok_mix')
    p.put_code(fail,[0x06,0,0xc3,cleanup&255,(cleanup>>8)&255,cleanup>>16])
    p.jp24(a);p.lab('z_wait')
    loop=[0xfb,0x16,2];outer=len(loop);loop.extend([1,0xff,0xff]);inner=len(loop)
    loop.extend([0x5b,0x3a,0,0x83,1,0xb7,0x20,0]);foundfix=len(loop)-1
    loop.extend([0x0b,0x78,0xb1,0x20,0]);loop[-1]=(inner-len(loop))&255
    loop.extend([0x15,0x20,0]);loop[-1]=(outer-len(loop))&255
    loop.extend([0x3e,0]);found=len(loop);loop[foundfix]=(found-foundfix-1)&255
    loop.extend([0xf3,0x47,0x5b,0xc3,cleanup&255,(cleanup>>8)&255,cleanup>>16]);p.db(*loop)
    p.lab('ok_mix');p.check(0x6d,'MIXZ_EVENT');p.get_byte(0x02ffff,2,'MADL_MARKER2')
    p.finish()

if __name__=='__main__':
    for f in (ld8,incdec,add24,flags24,absrr,alu8,cb8,exchange,stack,stackex,jumps,relative,calls,conditionalcalls,block,blockcompare,lea,pea,mlt,indirectrr,suffix,mixedcall,restart): f()
    for mode in ('IM1','IM2','NMI','MIXA'):interrupt_test(mode)
    mixed_irq_z80()
