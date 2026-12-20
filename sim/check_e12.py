#!/usr/bin/env python3
"""Native LEA, PEA and extended indirect LD: raw decode plus independent model.
Not RTL simulation or timing analysis."""
from check_e7 import expect,s
import random
N='next state control'; T='transaction type control'; A='address output control'
OP='alu operation control'; AA='alu a input control'; AB='alu b input control'
W='register write control'; DI='data input register control'; DO='data output register control'
def ex(t,st,p,o,v):expect(t,st,p,o,'`'+v)
lea={2:('BC','IX'),3:('BC','IY'),0x12:('DE','IX'),0x13:('DE','IY'),
     0x22:('HL','IX'),0x23:('HL','IY'),0x32:('IX','IX'),0x33:('IY','IY'),
     0x54:('IX','IY'),0x55:('IY','IX')}
for o,(dst,src) in lea.items():
 for t,st,v in [(N,'DEC2','sOF1B'),(N,'OF1B','sIF1A'),(N,'IF1A','sIF1B'),
                (DI,'OF1B','DI_DI10'),(OP,'IF1A','ALUOP_ADS'),
                (AA,'IF1A','ALUA_'+src),(AB,'IF1A','ALUB_DIN'),(W,'IF1B','WREG_'+dst)]:
  ex(t,st,8,o,v)
for o,src in [(0x65,'IX'),(0x66,'IY')]:
 for t,st,v in [(N,'DEC2','sOF1B'),(N,'OF1B','sADR1'),(N,'ADR1','sADR2'),
                (DI,'OF1B','DI_DI10'),(OP,'ADR1','ALUOP_ADD'),(AA,'ADR1','ALUA_M1'),
                (AB,'ADR1','ALUB_SP'),(W,'ADR2','WREG_SP'),(T,'ADR2','TRAN_STK'),
                (OP,'ADR2','ALUOP_ADS'),(AA,'ADR2','ALUA_'+src),(AB,'ADR2','ALUB_DIN'),
                (N,'ADR2','sWR1A'),(W,'WR1A','WREG_TMP'),(DO,'WR1A','DO_MSB'),
                (OP,'WR1A','ALUOP_ADD'),(AA,'WR1A','ALUA_M1'),(AB,'WR1A','ALUB_SP'),
                (N,'WR1A','sWR1B'),(W,'WR1B','WREG_SP'),(T,'WR1B','TRAN_STK'),
                (N,'WR1B','sWR2A'),(OP,'WR1B','ALUOP_PASS'),(AB,'WR1B','ALUB_TMP'),
                (DO,'WR2A','DO_LSB'),(N,'WR2B','sIF1A')]:
  ex(t,st,8,o,v)
print('LEA 10 forms and PEA 2 forms: original low-word control paths PASS')
forms={}
for p,base in [(8,'HL'),(4,'IX'),(5,'IY')]:
 same='IY' if p==5 else 'IX'
 other='IX' if p==5 else 'IY'
 read={7:'BC',0x17:'DE',0x27:'HL',0x37:same,(0x36 if p==8 else 0x31):other}
 write={0xf:'BC',0x1f:'DE',0x2f:'HL',0x3f:same,0x3e:other}
 for rd,table in [(True,read),(False,write)]:
  for o,dst in table.items():
   forms[p,o]=(rd,dst)
   bus='RD' if rd else 'WR'
   for t,st,v in [(N,'DEC2','sADR2' if p==8 else 'sOF1B'),
                  (T,'ADR2','TRAN_MEM'),(N,'ADR2','s'+bus+'1A'),
                  (N,bus+'1A','s'+bus+'1B'),(N,bus+'1B','s'+bus+'2A'),
                  (N,bus+'2A','s'+bus+'2B'),(N,bus+'2B','sIF1A'),
                  (A,bus+'1A','ADD_ALU'),(OP,bus+'1A','ALUOP_ADD'),
                  (AA,bus+'1A','ALUA_ONE'),(AB,bus+'1A','ALUB_HL' if p==8 else 'ALUB_TMP'),
                  (T,bus+'1B','TRAN_MEM'),(A,bus+'2A','ADD_PC'),(T,bus+'2B','TRAN_IF')]:
    ex(t,st,p,o,v)
   if p==8:ex(A,'DEC2',p,o,'ADD_HL')
   else:
    for t,st,v in [(N,'OF1B','sADR1'),(N,'ADR1','sADR2'),(DI,'OF1B','DI_DI10'),
                   (A,'ADR1','ADD_ALU'),(OP,'ADR1','ALUOP_ADS'),(AB,'ADR1','ALUB_DIN'),
                   (W,'ADR2','WREG_TMP')]:ex(t,st,p,o,v)
   if rd:
    for t,st,v in [(DI,'RD1B','DI_DI0'),(DI,'RD2B','DI_DI1'),
                   (W,'IF1B','WREG_'+dst),(AB,'IF1A','ALUB_DIN')]:ex(t,st,p,o,v)
   else:
    for t,st,v in [(DO,'WR1A','DO_LSB'),(DO,'WR2A','DO_MSB')]:ex(t,st,p,o,v)
   print(f'{p:X}:{o:02X} {dst} {"read" if rd else "write"} from {base} path PASS')
# Check every page/opcode combination against the hardware predicates.
for p in range(16):
 for o in range(256):
  assert (p==8 and ((o&0xce)==2 or o in (0x54,0x55)))==(p==8 and o in lea)
  idx=p in (4,5)
  ext=(p==8 or idx) and ((o&0xc7==7 and o>>4&3!=3) or o in (0x37,0x3e,0x3f) or o==(0x31 if idx else 0x36))
  assert ext==((p,o) in forms)
  if ext:
   dst=['BC','DE','HL','IX','IY'][o>>4&3 if o>>4&3!=3 else 4 if ((bool(p&1)^(o in (0x31,0x3e))) if idx else not(o&1)) else 3]
   assert (not bool(o&8),dst)==forms[p,o]
print('4096 page/opcode combinations: LEA and 30 extended LD guards/destination PASS')
for token in ['wire pea24 = native_ctrl', 'wire lea_wr = lea24 && state_reg == `sIF1B && ld_regf',
              'wire stack_push = pea24 ||', 'ind_rr_opcode = native_ctrl',
              'rr_xfer_bank_base = ind_rr_opcode ? mem_addr_bank : abs_rr_base',
              'rr_xfer_bank_step = ind_rr_opcode ? ind_rr_cross : (data_long && abs_rr_wrap)',
              "abs_rr_loop ? rr_xfer_base_low == 16'hfffe : (&rr_xfer_base_low)",
              '({8{upper_data_take[3]}} & index_addr_upper)', 'pea24 && !stack_third && state_reg == `sWR1A',
              'abs_rr_third && (abs_rr_opcode || ind_rr_opcode) && rr_xfer_read',
              'alua_reg[`AA_IY] ? iy_long[23:16] : ix_long[23:16]',
              'rr_xfer_bank = rr_xfer_bank_step ? rr_xfer_inc_bank : rr_xfer_bank_base']:
 assert token in s,token
# Signed displacement: all low words and all byte displacements.
# Use all bank values via a deterministic rotating assignment and boundary cases.
M=0xffffff
count=0
for lo in range(65536):
 for d in range(256):
  bank=(lo+d)&255
  sign=d>=128; sd=d-256 if sign else d
  total=lo+(sd&0xffff)
  upper=(bank+(-1 if sign else 1))&255 if bool(total>>16)^sign else bank
  actual=(upper<<16)|(total&65535)
  assert actual==(((bank<<16)|lo)+sd)&M
  count+=1
print(f'{count} signed effective-address carry/borrow cases PASS')
# All low words, rotated banks; second and third address bank is previous
# transaction's latched bank. Byte order independent of register overlap.
for lo in range(65536):
 bank=lo&255; base=(bank<<16)|lo
 b1=(bank+(lo==65535))&255
 b2=(b1+(lo==65534))&255
 assert ((b1<<16)|((lo+1)&65535))==(base+1)&M
 assert ((b2<<16)|((lo+2)&65535))==(base+2)&M
rng=random.Random(12)
for base in [0,1,0xffff,0xfffe,0xffffff,0xfffffe,0x10000]+[rng.randrange(1<<24) for _ in range(512)]:
 for pointer in [0,1,2,0x10000,0x10001,0x10002,0xffffff]:
  value=(base+rng.randrange(-128,128))&M
  trace=[((pointer-i)&M,(value>>(8*(3-i)))&255) for i in (1,2,3)]
  assert bytes(v for _,v in reversed(trace))==value.to_bytes(3,'little')
  assert trace[-1][0]==(pointer-3)&M
print('65536 indirect base low-word cases and 3633 PEA push address/byte-order cases PASS')
