org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 03Eh,0D4h,0EDh,06Eh,0FEh,0D4h
    db 0CAh
    dw fail_MODE_OFF_NO_READ
    db 0FEh,0A4h,0C2h
    dw fail_MODE_OFF_WRONG_MODE
    db 0EDh,073h
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; SAVE_SPL
    db 0EDh,073h
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check1
check1:
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; OFF_BC_Z_LIS
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_OFF_BC_Z_LIS
z_OFF_BC_Z_LIS:
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_OFF_BC_Z_LIS
    db 000h
a_OFF_BC_Z_LIS:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,069h,0CAh
    dw ok_OFF_BC_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_OFF_BC_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_OFF_BC_Z_LIS_LEN_OTHER
ok_OFF_BC_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_OFF_BC_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_OFF_BC_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,004h,0C2h
    dw fail_OFF_BC_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; OFF_BC_Z_SIL
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_OFF_BC_Z_SIL
z_OFF_BC_Z_SIL:
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_OFF_BC_Z_SIL
    db 000h
a_OFF_BC_Z_SIL:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,06Ah,0CAh
    dw ok_OFF_BC_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_OFF_BC_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_OFF_BC_Z_SIL_LEN_OTHER
ok_OFF_BC_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_OFF_BC_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_OFF_BC_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; OFF_BC_A_LIS
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,069h,0CAh
    dw ok_OFF_BC_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_OFF_BC_A_LIS_LEN_OLD
    db 0C3h
    dw fail_OFF_BC_A_LIS_LEN_OTHER
ok_OFF_BC_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_OFF_BC_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_OFF_BC_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,004h,0C2h
    dw fail_OFF_BC_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; OFF_BC_A_SIL
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,06Ah,0CAh
    dw ok_OFF_BC_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_OFF_BC_A_SIL_LEN_NEW
    db 0C3h
    dw fail_OFF_BC_A_SIL_LEN_OTHER
ok_OFF_BC_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_OFF_BC_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_OFF_BC_A_SIL_HI
    db 0F3h,03Eh,0D1h,0EDh,06Dh
    db 03Eh,0D4h,0EDh,06Eh,0FEh,0D4h
    db 0CAh
    dw fail_MODE_SET_NO_READ
    db 0FEh,0A5h,0C2h
    dw fail_MODE_SET_WRONG_MODE
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; BC_Z_LIS
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_BC_Z_LIS
z_BC_Z_LIS:
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_BC_Z_LIS
    db 000h
a_BC_Z_LIS:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,069h,0CAh
    dw ok_BC_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_BC_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_BC_Z_LIS_LEN_OTHER
ok_BC_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_BC_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_BC_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_BC_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; BC_Z_SIL
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_BC_Z_SIL
z_BC_Z_SIL:
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_BC_Z_SIL
    db 000h
a_BC_Z_SIL:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,06Ah,0CAh
    dw ok_BC_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_BC_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_BC_Z_SIL_LEN_OTHER
ok_BC_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_BC_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_BC_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; BC_A_LIS
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,069h,0CAh
    dw ok_BC_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_BC_A_LIS_LEN_OLD
    db 0C3h
    dw fail_BC_A_LIS_LEN_OTHER
ok_BC_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_BC_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_BC_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_BC_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; BC_A_SIL
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,06Ah,0CAh
    dw ok_BC_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_BC_A_SIL_LEN_NEW
    db 0C3h
    dw fail_BC_A_SIL_LEN_OTHER
ok_BC_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_BC_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_BC_A_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; DE_Z_LIS
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_DE_Z_LIS
z_DE_Z_LIS:
    db 03Eh,069h
    db 049h
    db 011h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_DE_Z_LIS
    db 000h
a_DE_Z_LIS:
    db 0EDh,053h
    dw snap
    db 000h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,069h,0CAh
    dw ok_DE_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_DE_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_DE_Z_LIS_LEN_OTHER
ok_DE_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_DE_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_DE_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_DE_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; DE_Z_SIL
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_DE_Z_SIL
z_DE_Z_SIL:
    db 03Eh,069h
    db 052h
    db 011h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_DE_Z_SIL
    db 000h
a_DE_Z_SIL:
    db 0EDh,053h
    dw snap
    db 000h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,06Ah,0CAh
    dw ok_DE_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_DE_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_DE_Z_SIL_LEN_OTHER
ok_DE_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_DE_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_DE_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; DE_A_LIS
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 011h,078h,056h
    db 0EDh,053h
    dw snap
    db 000h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,069h,0CAh
    dw ok_DE_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_DE_A_LIS_LEN_OLD
    db 0C3h
    dw fail_DE_A_LIS_LEN_OTHER
ok_DE_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_DE_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_DE_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_DE_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; DE_A_SIL
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 011h,078h,056h,03Ch
    db 0EDh,053h
    dw snap
    db 000h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,06Ah,0CAh
    dw ok_DE_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_DE_A_SIL_LEN_NEW
    db 0C3h
    dw fail_DE_A_SIL_LEN_OTHER
ok_DE_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_DE_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_DE_A_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; HL_Z_LIS
    db 021h,034h,012h,004h
    db 040h,0C3h
    dw z_HL_Z_LIS
z_HL_Z_LIS:
    db 03Eh,069h
    db 049h
    db 021h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_HL_Z_LIS
    db 000h
a_HL_Z_LIS:
    db 022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,069h,0CAh
    dw ok_HL_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_HL_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_HL_Z_LIS_LEN_OTHER
ok_HL_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_HL_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_HL_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_HL_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; HL_Z_SIL
    db 021h,034h,012h,004h
    db 040h,0C3h
    dw z_HL_Z_SIL
z_HL_Z_SIL:
    db 03Eh,069h
    db 052h
    db 021h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_HL_Z_SIL
    db 000h
a_HL_Z_SIL:
    db 022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,06Ah,0CAh
    dw ok_HL_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_HL_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_HL_Z_SIL_LEN_OTHER
ok_HL_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_HL_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_HL_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; HL_A_LIS
    db 021h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 021h,078h,056h
    db 022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,069h,0CAh
    dw ok_HL_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_HL_A_LIS_LEN_OLD
    db 0C3h
    dw fail_HL_A_LIS_LEN_OTHER
ok_HL_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_HL_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_HL_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_HL_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; HL_A_SIL
    db 021h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 021h,078h,056h,03Ch
    db 022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,06Ah,0CAh
    dw ok_HL_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_HL_A_SIL_LEN_NEW
    db 0C3h
    dw fail_HL_A_SIL_LEN_OTHER
ok_HL_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_HL_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_HL_A_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; IX_Z_LIS
    db 0DDh,021h,034h,012h,004h
    db 040h,0C3h
    dw z_IX_Z_LIS
z_IX_Z_LIS:
    db 03Eh,069h
    db 049h
    db 0DDh,021h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_LIS
    db 000h
a_IX_Z_LIS:
    db 0DDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,069h,0CAh
    dw ok_IX_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_IX_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_IX_Z_LIS_LEN_OTHER
ok_IX_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IX_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_IX_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IX_Z_SIL
    db 0DDh,021h,034h,012h,004h
    db 040h,0C3h
    dw z_IX_Z_SIL
z_IX_Z_SIL:
    db 03Eh,069h
    db 052h
    db 0DDh,021h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_SIL
    db 000h
a_IX_Z_SIL:
    db 0DDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,06Ah,0CAh
    dw ok_IX_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_IX_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_IX_Z_SIL_LEN_OTHER
ok_IX_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IX_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_A_LIS
    db 0DDh,021h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 0DDh,021h,078h,056h
    db 0DDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,069h,0CAh
    dw ok_IX_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_IX_A_LIS_LEN_OLD
    db 0C3h
    dw fail_IX_A_LIS_LEN_OTHER
ok_IX_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IX_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_IX_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IX_A_SIL
    db 0DDh,021h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 0DDh,021h,078h,056h,03Ch
    db 0DDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,06Ah,0CAh
    dw ok_IX_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_IX_A_SIL_LEN_NEW
    db 0C3h
    dw fail_IX_A_SIL_LEN_OTHER
ok_IX_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IX_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IY_Z_LIS
    db 0FDh,021h,034h,012h,004h
    db 040h,0C3h
    dw z_IY_Z_LIS
z_IY_Z_LIS:
    db 03Eh,069h
    db 049h
    db 0FDh,021h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_LIS
    db 000h
a_IY_Z_LIS:
    db 0FDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,069h,0CAh
    dw ok_IY_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_IY_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_IY_Z_LIS_LEN_OTHER
ok_IY_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IY_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_IY_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IY_Z_SIL
    db 0FDh,021h,034h,012h,004h
    db 040h,0C3h
    dw z_IY_Z_SIL
z_IY_Z_SIL:
    db 03Eh,069h
    db 052h
    db 0FDh,021h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_SIL
    db 000h
a_IY_Z_SIL:
    db 0FDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,06Ah,0CAh
    dw ok_IY_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_IY_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_IY_Z_SIL_LEN_OTHER
ok_IY_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IY_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IY_A_LIS
    db 0FDh,021h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 0FDh,021h,078h,056h
    db 0FDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,069h,0CAh
    dw ok_IY_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_IY_A_LIS_LEN_OLD
    db 0C3h
    dw fail_IY_A_LIS_LEN_OTHER
ok_IY_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IY_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,000h,0C2h
    dw fail_IY_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; IY_A_SIL
    db 0FDh,021h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 0FDh,021h,078h,056h,03Ch
    db 0FDh,022h
    dw snap
    db 000h
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,06Ah,0CAh
    dw ok_IY_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_IY_A_SIL_LEN_NEW
    db 0C3h
    dw fail_IY_A_SIL_LEN_OTHER
ok_IY_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_IY_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; SP_Z_LIS
    db 031h,034h,012h,004h
    db 040h,0C3h
    dw z_SP_Z_LIS
z_SP_Z_LIS:
    db 03Eh,069h
    db 049h
    db 031h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_SP_Z_LIS
    db 000h
a_SP_Z_LIS:
    db 040h,0C3h
    dw check26
check26:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; SNAP_SPL
    db 0EDh,073h
    dw snap_spl
    db 000h
    db 0EDh,07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,069h,0CAh
    dw ok_SP_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_SP_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_SP_Z_LIS_LEN_OTHER
ok_SP_Z_LIS_LEN:
    db 03Ah
    dw snap_spl
    db 0FEh,078h,0C2h
    dw fail_SP_Z_LIS_LO
    db 03Ah
    dw snap_spl+1
    db 0FEh,056h,0C2h
    dw fail_SP_Z_LIS_HI
    db 03Ah
    dw snap_spl+2
    db 0FEh,000h,0C2h
    dw fail_SP_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; SP_Z_SIL
    db 031h,034h,012h,004h
    db 040h,0C3h
    dw z_SP_Z_SIL
z_SP_Z_SIL:
    db 03Eh,069h
    db 052h
    db 031h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_SP_Z_SIL
    db 000h
a_SP_Z_SIL:
    db 040h,0C3h
    dw check28
check28:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; SNAP_SPL
    db 0EDh,073h
    dw snap_spl
    db 000h
    db 0EDh,07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,06Ah,0CAh
    dw ok_SP_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_SP_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_SP_Z_SIL_LEN_OTHER
ok_SP_Z_SIL_LEN:
    db 03Ah
    dw snap_sps
    db 0FEh,078h,0C2h
    dw fail_SP_Z_SIL_LO
    db 03Ah
    dw snap_sps+1
    db 0FEh,056h,0C2h
    dw fail_SP_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; SP_A_LIS
    db 031h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 031h,078h,056h
    db 040h,0C3h
    dw check30
check30:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; SNAP_SPL
    db 0EDh,073h
    dw snap_spl
    db 000h
    db 0EDh,07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,069h,0CAh
    dw ok_SP_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_SP_A_LIS_LEN_OLD
    db 0C3h
    dw fail_SP_A_LIS_LEN_OTHER
ok_SP_A_LIS_LEN:
    db 03Ah
    dw snap_spl
    db 0FEh,078h,0C2h
    dw fail_SP_A_LIS_LO
    db 03Ah
    dw snap_spl+1
    db 0FEh,056h,0C2h
    dw fail_SP_A_LIS_HI
    db 03Ah
    dw snap_spl+2
    db 0FEh,000h,0C2h
    dw fail_SP_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; SP_A_SIL
    db 031h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 031h,078h,056h,03Ch
    db 040h,0C3h
    dw check32
check32:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; SNAP_SPL
    db 0EDh,073h
    dw snap_spl
    db 000h
    db 0EDh,07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check33
check33:
    db 0FEh,06Ah,0CAh
    dw ok_SP_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_SP_A_SIL_LEN_NEW
    db 0C3h
    dw fail_SP_A_SIL_LEN_OTHER
ok_SP_A_SIL_LEN:
    db 03Ah
    dw snap_sps
    db 0FEh,078h,0C2h
    dw fail_SP_A_SIL_LO
    db 03Ah
    dw snap_sps+1
    db 0FEh,056h,0C2h
    dw fail_SP_A_SIL_HI
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 03Eh,0D4h,0EDh,06Eh,0FEh,0D4h
    db 0CAh
    dw fail_MODE_CLEAR_NO_READ
    db 0FEh,0A4h,0C2h
    dw fail_MODE_CLEAR_WRONG_MODE
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; CLEAR_BC_Z_LIS
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_CLEAR_BC_Z_LIS
z_CLEAR_BC_Z_LIS:
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0F3h,05Bh,0C3h
    dw a_CLEAR_BC_Z_LIS
    db 000h
a_CLEAR_BC_Z_LIS:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,069h,0CAh
    dw ok_CLEAR_BC_Z_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_CLEAR_BC_Z_LIS_LEN_OLD
    db 0C3h
    dw fail_CLEAR_BC_Z_LIS_LEN_OTHER
ok_CLEAR_BC_Z_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_CLEAR_BC_Z_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_CLEAR_BC_Z_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,004h,0C2h
    dw fail_CLEAR_BC_Z_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; CLEAR_BC_Z_SIL
    db 001h,034h,012h,004h
    db 040h,0C3h
    dw z_CLEAR_BC_Z_SIL
z_CLEAR_BC_Z_SIL:
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0F3h,05Bh,0C3h
    dw a_CLEAR_BC_Z_SIL
    db 000h
a_CLEAR_BC_Z_SIL:
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check35
check35:
    db 0FEh,06Ah,0CAh
    dw ok_CLEAR_BC_Z_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_CLEAR_BC_Z_SIL_LEN_NEW
    db 0C3h
    dw fail_CLEAR_BC_Z_SIL_LEN_OTHER
ok_CLEAR_BC_Z_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_CLEAR_BC_Z_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_CLEAR_BC_Z_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; CLEAR_BC_A_LIS
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 001h,078h,056h
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,069h,0CAh
    dw ok_CLEAR_BC_A_LIS_LEN
    db 0FEh,06Ah
    db 0CAh
    dw fail_CLEAR_BC_A_LIS_LEN_OLD
    db 0C3h
    dw fail_CLEAR_BC_A_LIS_LEN_OTHER
ok_CLEAR_BC_A_LIS_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_CLEAR_BC_A_LIS_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_CLEAR_BC_A_LIS_HI
    db 03Ah
    dw snap+2
    db 0FEh,004h,0C2h
    dw fail_CLEAR_BC_A_LIS_UP
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; CLEAR_BC_A_SIL
    db 001h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 001h,078h,056h,03Ch
    db 0EDh,043h
    dw snap
    db 000h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,06Ah,0CAh
    dw ok_CLEAR_BC_A_SIL_LEN
    db 0FEh,069h
    db 0CAh
    dw fail_CLEAR_BC_A_SIL_LEN_NEW
    db 0C3h
    dw fail_CLEAR_BC_A_SIL_LEN_OTHER
ok_CLEAR_BC_A_SIL_LEN:
    db 03Ah
    dw snap
    db 0FEh,078h,0C2h
    dw fail_CLEAR_BC_A_SIL_LO
    db 03Ah
    dw snap+1
    db 0FEh,056h,0C2h
    dw fail_CLEAR_BC_A_SIL_HI
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 03Eh,0D4h,0EDh,06Eh,0FEh,0D4h
    db 0CAh
    dw fail_MODE_END_NO_READ
    db 0FEh,0A4h,0C2h
    dw fail_MODE_END_WRONG_MODE
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_OFF_NO_READ:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_OFF_NO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_OFF_WRONG_MODE:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_OFF_WRONG_MODE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OFF_BC_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_OFF_BC_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_SET_NO_READ:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_SET_NO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_SET_WRONG_MODE:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_SET_WRONG_MODE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_BC_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_DE_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_HL_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_SP_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_CLEAR_NO_READ:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_CLEAR_NO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_CLEAR_WRONG_MODE:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_CLEAR_WRONG_MODE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_Z_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_Z_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_LIS_LEN_OLD:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_LIS_LEN_OLD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_LIS_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_LIS_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_LIS_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_LIS_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_LIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_LIS_UP:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_LIS_UP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_SIL_LEN_NEW:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_SIL_LEN_NEW
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_SIL_LEN_OTHER:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_SIL_LEN_OTHER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_SIL_LO:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CLEAR_BC_A_SIL_HI:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_CLEAR_BC_A_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_END_NO_READ:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_END_NO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MODE_END_WRONG_MODE:
    db 0F3h,03Eh,0D0h,0EDh,06Dh
    db 0FBh
    db 011h
    dw msg_MODE_END_WRONG_MODE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,04Eh,031h,032h,041h,033h,041h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_MODE_OFF_NO_READ:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,04Fh,046h,046h,05Fh,04Eh,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_MODE_OFF_WRONG_MODE:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,04Fh,046h,046h,05Fh,057h,052h,04Fh,04Eh,047h,05Fh,04Dh,04Fh,044h,045h,00Dh,00Ah,024h
msg_OFF_BC_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_OFF_BC_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_OFF_BC_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_OFF_BC_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_OFF_BC_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_OFF_BC_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_OFF_BC_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_OFF_BC_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_OFF_BC_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_OFF_BC_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_OFF_BC_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_OFF_BC_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_OFF_BC_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_OFF_BC_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_OFF_BC_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_OFF_BC_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_OFF_BC_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_OFF_BC_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Fh,046h,046h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_MODE_SET_NO_READ:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,053h,045h,054h,05Fh,04Eh,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_MODE_SET_WRONG_MODE:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,053h,045h,054h,05Fh,057h,052h,04Fh,04Eh,047h,05Fh,04Dh,04Fh,044h,045h,00Dh,00Ah,024h
msg_BC_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_BC_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_BC_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_BC_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_BC_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_BC_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_BC_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_BC_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_BC_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_BC_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_BC_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_BC_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_BC_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_BC_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_DE_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_DE_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_DE_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_DE_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_DE_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_DE_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_DE_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_DE_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_DE_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_DE_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_DE_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_DE_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_DE_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_DE_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_DE_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_DE_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_DE_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_DE_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_HL_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_HL_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_HL_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_HL_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_HL_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_HL_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_HL_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_HL_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_HL_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_HL_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_HL_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_HL_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_HL_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_HL_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_HL_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_HL_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_HL_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_HL_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_IX_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_IX_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IX_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IX_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IX_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_IX_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_IX_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IX_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IX_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_IX_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_IX_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IX_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IX_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IX_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_IX_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_IX_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IX_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IX_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_IY_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_IY_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IY_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IY_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IY_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_IY_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_IY_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IY_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IY_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_IY_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_IY_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IY_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IY_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IY_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_IY_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_IY_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_IY_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IY_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_SP_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_SP_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_SP_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_SP_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_SP_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_SP_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_SP_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_SP_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_SP_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_SP_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_SP_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_SP_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_SP_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_SP_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_MODE_CLEAR_NO_READ:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,043h,04Ch,045h,041h,052h,05Fh,04Eh,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_MODE_CLEAR_WRONG_MODE:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,043h,04Ch,045h,041h,052h,05Fh,057h,052h,04Fh,04Eh,047h,05Fh,04Dh,04Fh,044h,045h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_CLEAR_BC_Z_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_CLEAR_BC_Z_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_CLEAR_BC_Z_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_CLEAR_BC_A_LIS_LEN_OLD:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,04Ch,044h,00Dh,00Ah,024h
msg_CLEAR_BC_A_LIS_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_CLEAR_BC_A_LIS_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_CLEAR_BC_A_LIS_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_CLEAR_BC_A_LIS_UP:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,055h,050h,00Dh,00Ah,024h
msg_CLEAR_BC_A_SIL_LEN_NEW:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Eh,045h,057h,00Dh,00Ah,024h
msg_CLEAR_BC_A_SIL_LEN_OTHER:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,05Fh,04Fh,054h,048h,045h,052h,00Dh,00Ah,024h
msg_CLEAR_BC_A_SIL_LO:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_CLEAR_BC_A_SIL_HI:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,043h,04Ch,045h,041h,052h,05Fh,042h,043h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_MODE_END_NO_READ:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,045h,04Eh,044h,05Fh,04Eh,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_MODE_END_WRONG_MODE:
    db 041h,044h,04Ch,033h,031h,04Ch,020h,046h,041h,049h,04Ch,020h,04Dh,04Fh,044h,045h,05Fh,045h,04Eh,044h,05Fh,057h,052h,04Fh,04Eh,047h,05Fh,04Dh,04Fh,044h,045h,00Dh,00Ah,024h
saved_sps:
    db 000h,000h
saved_spl:
    db 000h,000h,000h
snap_sps:
    db 000h,000h
snap_spl:
    db 000h,000h,000h
snap:
    db 000h,000h,000h,000h
