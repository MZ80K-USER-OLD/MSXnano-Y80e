org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; LD_Z_SIS
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_LD_Z_SIS
z_LD_Z_SIS:
    db 03Eh,069h
    db 040h
    db 001h,034h,012h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_LD_Z_SIS
    db 000h
a_LD_Z_SIS:
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,06Ah,0C2h
    dw fail_Z_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_Z_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_Z_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_Z_SIS_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_Z_SIS_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_Z_SIS_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,004h,0C2h
    dw fail_Z_SIS_BC
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; IX_Z_SIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IX_Z_SIS
z_IX_Z_SIS:
    db 03Eh,069h
    db 040h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_SIS
    db 000h
a_IX_Z_SIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,06Ah,0C2h
    dw fail_IX_Z_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_Z_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IX_Z_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; IX_Z_SIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check3
check3:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IX_Z_SIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IX_Z_SIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; IY_Z_SIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IY_Z_SIS
z_IY_Z_SIS:
    db 03Eh,069h
    db 040h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_SIS
    db 000h
a_IY_Z_SIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,06Ah,0C2h
    dw fail_IY_Z_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_Z_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IY_Z_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; IY_Z_SIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check5
check5:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IY_Z_SIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IY_Z_SIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; CB_Z_SIS
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_CB_Z_SIS
z_CB_Z_SIS:
    db 03Eh,069h
    db 0CBh,040h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_CB_Z_SIS
    db 000h
a_CB_Z_SIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,06Ah,0C2h
    dw fail_CB_Z_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_Z_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_Z_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_CB_Z_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; LD_Z_LIS
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_LD_Z_LIS
z_LD_Z_LIS:
    db 03Eh,069h
    db 049h
    db 001h,034h,012h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_LD_Z_LIS
    db 000h
a_LD_Z_LIS:
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,06Ah,0C2h
    dw fail_Z_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_Z_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_Z_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_Z_LIS_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_Z_LIS_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_Z_LIS_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,000h,0C2h
    dw fail_Z_LIS_BC
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; IX_Z_LIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IX_Z_LIS
z_IX_Z_LIS:
    db 03Eh,069h
    db 049h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_LIS
    db 000h
a_IX_Z_LIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,06Ah,0C2h
    dw fail_IX_Z_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_Z_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IX_Z_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; IX_Z_LIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check9
check9:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IX_Z_LIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IX_Z_LIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; IY_Z_LIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IY_Z_LIS
z_IY_Z_LIS:
    db 03Eh,069h
    db 049h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_LIS
    db 000h
a_IY_Z_LIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,06Ah,0C2h
    dw fail_IY_Z_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_Z_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IY_Z_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; IY_Z_LIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check11
check11:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IY_Z_LIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IY_Z_LIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; CB_Z_LIS
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_CB_Z_LIS
z_CB_Z_LIS:
    db 03Eh,069h
    db 0CBh,049h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_CB_Z_LIS
    db 000h
a_CB_Z_LIS:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,06Ah,0C2h
    dw fail_CB_Z_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_Z_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_Z_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_CB_Z_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; LD_Z_SIL
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_LD_Z_SIL
z_LD_Z_SIL:
    db 03Eh,069h
    db 052h
    db 001h,034h,012h,03Ch
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_LD_Z_SIL
    db 000h
a_LD_Z_SIL:
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,06Ah,0C2h
    dw fail_Z_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_Z_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_Z_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_Z_SIL_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_Z_SIL_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_Z_SIL_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,004h,0C2h
    dw fail_Z_SIL_BC
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IX_Z_SIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IX_Z_SIL
z_IX_Z_SIL:
    db 03Eh,069h
    db 052h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_SIL
    db 000h
a_IX_Z_SIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,06Ah,0C2h
    dw fail_IX_Z_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_Z_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IX_Z_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; IX_Z_SIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check15
check15:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IX_Z_SIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IX_Z_SIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IY_Z_SIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IY_Z_SIL
z_IY_Z_SIL:
    db 03Eh,069h
    db 052h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_SIL
    db 000h
a_IY_Z_SIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,06Ah,0C2h
    dw fail_IY_Z_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_Z_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IY_Z_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; IY_Z_SIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check17
check17:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IY_Z_SIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IY_Z_SIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; CB_Z_SIL
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_CB_Z_SIL
z_CB_Z_SIL:
    db 03Eh,069h
    db 0CBh,052h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_CB_Z_SIL
    db 000h
a_CB_Z_SIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,06Ah,0C2h
    dw fail_CB_Z_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_Z_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_Z_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_CB_Z_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; LD_Z_LIL
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_LD_Z_LIL
z_LD_Z_LIL:
    db 03Eh,069h
    db 05Bh
    db 001h,034h,012h,03Ch
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_LD_Z_LIL
    db 000h
a_LD_Z_LIL:
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,06Ah,0C2h
    dw fail_Z_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_Z_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_Z_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_Z_LIL_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_Z_LIL_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_Z_LIL_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,03Ch,0C2h
    dw fail_Z_LIL_BC
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_Z_LIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IX_Z_LIL
z_IX_Z_LIL:
    db 03Eh,069h
    db 05Bh
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IX_Z_LIL
    db 000h
a_IX_Z_LIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,06Ah,0C2h
    dw fail_IX_Z_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_Z_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_Z_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IX_Z_LIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IX_Z_LIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check21
check21:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IX_Z_LIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IX_Z_LIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IY_Z_LIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw z_IY_Z_LIL
z_IY_Z_LIL:
    db 03Eh,069h
    db 05Bh
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_IY_Z_LIL
    db 000h
a_IY_Z_LIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,06Ah,0C2h
    dw fail_IY_Z_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_Z_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_Z_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_IY_Z_LIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IY_Z_LIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check23
check23:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IY_Z_LIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IY_Z_LIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; CB_Z_LIL
    db 011h,034h,012h,004h
    db 040h,0C3h
    dw z_CB_Z_LIL
z_CB_Z_LIL:
    db 03Eh,069h
    db 0CBh,05Bh
    db 011h,078h,056h
    db 03Ch
    db 0F3h,05Bh,0C3h
    dw a_CB_Z_LIL
    db 000h
a_CB_Z_LIL:
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,06Ah,0C2h
    dw fail_CB_Z_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_Z_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_Z_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,004h,0C2h
    dw fail_CB_Z_LIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; LD_A_SIS
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 040h
    db 001h,034h,012h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,06Ah,0C2h
    dw fail_A_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_A_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_A_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_A_SIS_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_A_SIS_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_A_SIS_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,004h,0C2h
    dw fail_A_SIS_BC
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; IX_A_SIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 040h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,06Ah,0C2h
    dw fail_IX_A_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_A_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IX_A_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; IX_A_SIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check27
check27:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IX_A_SIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IX_A_SIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; IY_A_SIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 040h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,06Ah,0C2h
    dw fail_IY_A_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_A_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IY_A_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; IY_A_SIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check29
check29:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IY_A_SIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IY_A_SIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; CB_A_SIS
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 0CBh,040h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,06Ah,0C2h
    dw fail_CB_A_SIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_A_SIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_A_SIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_CB_A_SIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; LD_A_LIS
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 049h
    db 001h,034h,012h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,06Ah,0C2h
    dw fail_A_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_A_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_A_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_A_LIS_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_A_LIS_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_A_LIS_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,000h,0C2h
    dw fail_A_LIS_BC
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; IX_A_LIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 049h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,06Ah,0C2h
    dw fail_IX_A_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_A_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IX_A_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; IX_A_LIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check33
check33:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IX_A_LIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IX_A_LIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; IY_A_LIS
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 049h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,06Ah,0C2h
    dw fail_IY_A_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_A_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IY_A_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; IY_A_LIS_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check35
check35:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IY_A_LIS_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IY_A_LIS_BANK2
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; CB_A_LIS
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 0CBh,049h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,06Ah,0C2h
    dw fail_CB_A_LIS_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_A_LIS_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_A_LIS_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_CB_A_LIS_NEXT
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; LD_A_SIL
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 052h
    db 001h,034h,012h,03Ch
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,06Ah,0C2h
    dw fail_A_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_A_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_A_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_A_SIL_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_A_SIL_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_A_SIL_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,004h,0C2h
    dw fail_A_SIL_BC
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; IX_A_SIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 052h
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,06Ah,0C2h
    dw fail_IX_A_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_A_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IX_A_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; IX_A_SIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check39
check39:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IX_A_SIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IX_A_SIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; IY_A_SIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 052h
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check40
check40:
    db 0FEh,06Ah,0C2h
    dw fail_IY_A_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_A_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IY_A_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; IY_A_SIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check41
check41:
    db 03Ah
    dw scratch
    db 0FEh,003h,0C2h
    dw fail_IY_A_SIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,042h,0C2h
    dw fail_IY_A_SIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; CB_A_SIL
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 0CBh,052h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check42
check42:
    db 0FEh,06Ah,0C2h
    dw fail_CB_A_SIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_A_SIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_A_SIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_CB_A_SIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; LD_A_LIL
    db 001h,0B2h,0A1h,004h
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 05Bh
    db 001h,034h,012h,03Ch
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,043h
    dw snap_bc
    db 000h
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check43
check43:
    db 0FEh,06Ah,0C2h
    dw fail_A_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_A_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_A_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_A_LIL_NEXT
    db 03Ah
    dw snap_bc
    db 0FEh,034h,0C2h
    dw fail_A_LIL_BC
    db 03Ah
    dw snap_bc+1
    db 0FEh,012h,0C2h
    dw fail_A_LIL_BC
    db 03Ah
    dw snap_bc+2
    db 0FEh,03Ch,0C2h
    dw fail_A_LIL_BC
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; IX_A_LIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0DDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 05Bh
    db 0DDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check44
check44:
    db 0FEh,06Ah,0C2h
    dw fail_IX_A_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IX_A_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IX_A_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IX_A_LIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; IX_A_LIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check45
check45:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IX_A_LIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IX_A_LIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step46
    db 000h
step46:
; IY_A_LIL
    db 011h,034h,012h,004h
    db 03Eh,081h
    db 032h
    dw scratch
    db 000h
    db 03Eh,042h
    db 032h
    dw scratch
    db 002h
    db 0FDh,021h
    dw scratch
    db 002h
    db 03Eh,069h
    db 05Bh
    db 0FDh,0CBh,000h,006h
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check46
check46:
    db 0FEh,06Ah,0C2h
    dw fail_IY_A_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_IY_A_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_IY_A_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_IY_A_LIL_NEXT
    db 0F3h,05Bh,0C3h
    dw step47
    db 000h
step47:
; IY_A_LIL_READ
    db 03Ah
    dw scratch
    db 002h
    db 032h
    dw snap_hi
    db 000h
    db 040h,0C3h
    dw check47
check47:
    db 03Ah
    dw scratch
    db 0FEh,081h,0C2h
    dw fail_IY_A_LIL_BANK0
    db 03Ah
    dw snap_hi
    db 0FEh,084h,0C2h
    dw fail_IY_A_LIL_BANK2
    db 0F3h,05Bh,0C3h
    dw step48
    db 000h
step48:
; CB_A_LIL
    db 011h,034h,012h,004h
    db 03Eh,069h
    db 0CBh,05Bh
    db 011h,078h,056h
    db 03Ch
    db 03Ch
    db 0EDh,053h
    dw snap_de
    db 000h
    db 040h,0C3h
    dw check48
check48:
    db 0FEh,06Ah,0C2h
    dw fail_CB_A_LIL_LEN
    db 03Ah
    dw snap_de
    db 0FEh,078h,0C2h
    dw fail_CB_A_LIL_NEXT
    db 03Ah
    dw snap_de+1
    db 0FEh,056h,0C2h
    dw fail_CB_A_LIL_NEXT
    db 03Ah
    dw snap_de+2
    db 0FEh,03Ch,0C2h
    dw fail_CB_A_LIL_NEXT
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_Z_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_Z_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_BC:
    db 0FBh
    db 011h
    dw msg_Z_SIS_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_CB_Z_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_Z_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_Z_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_Z_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_BC:
    db 0FBh
    db 011h
    dw msg_Z_LIS_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_CB_Z_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_Z_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_Z_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_Z_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_BC:
    db 0FBh
    db 011h
    dw msg_Z_SIL_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_SIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_Z_SIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_SIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_Z_SIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_CB_Z_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_Z_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_Z_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_Z_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_BC:
    db 0FBh
    db 011h
    dw msg_Z_LIL_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z_LIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_Z_LIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z_LIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_Z_LIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_CB_Z_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_Z_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_Z_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_A_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_A_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_BC:
    db 0FBh
    db 011h
    dw msg_A_SIS_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_IX_A_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_A_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_A_SIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_A_SIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_IY_A_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_A_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_A_SIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_A_SIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_CB_A_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_SIS_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_A_SIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_A_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_A_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_BC:
    db 0FBh
    db 011h
    dw msg_A_LIS_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_A_LIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIS_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_A_LIS_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_LIS_LEN:
    db 0FBh
    db 011h
    dw msg_CB_A_LIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_LIS_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_A_LIS_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_A_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_A_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_BC:
    db 0FBh
    db 011h
    dw msg_A_SIL_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_SIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_A_SIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_SIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_A_SIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_CB_A_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_SIL_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_A_SIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_A_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_A_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_BC:
    db 0FBh
    db 011h
    dw msg_A_LIL_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_IX_A_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IX_A_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IX_A_LIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_A_LIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IX_A_LIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_IY_A_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_IY_A_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIL_BANK0:
    db 0FBh
    db 011h
    dw msg_IY_A_LIL_BANK0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_A_LIL_BANK2:
    db 0FBh
    db 011h
    dw msg_IY_A_LIL_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_LIL_LEN:
    db 0FBh
    db 011h
    dw msg_CB_A_LIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CB_A_LIL_NEXT:
    db 0FBh
    db 011h
    dw msg_CB_A_LIL_NEXT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,033h,032h,050h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,033h,032h,050h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_Z_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_Z_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_SIS_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_Z_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_Z_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_Z_SIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_Z_SIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_Z_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_Z_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_Z_SIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_Z_SIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_Z_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_Z_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_Z_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_LIS_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_Z_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_Z_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_Z_LIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_Z_LIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_Z_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_Z_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_Z_LIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_Z_LIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_Z_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_Z_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_Z_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_SIL_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_Z_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_Z_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_Z_SIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_Z_SIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_Z_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_Z_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_Z_SIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_Z_SIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_Z_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_Z_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_Z_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_Z_LIL_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_Z_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_Z_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_Z_LIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_Z_LIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_Z_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_Z_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_Z_LIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_Z_LIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_Z_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_Z_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,05Ah,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_A_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_SIS_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_A_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_A_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_A_SIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_A_SIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_A_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_A_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_A_SIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_A_SIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_A_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_A_SIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,053h,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_A_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_LIS_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_A_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_A_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_A_LIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_A_LIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_A_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_A_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_A_LIS_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_A_LIS_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_A_LIS_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_A_LIS_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,04Ch,049h,053h,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_A_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_SIL_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_A_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_A_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_A_SIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_A_SIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_A_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_A_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_A_SIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_A_SIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_A_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_A_SIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,053h,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_A_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_A_LIL_BC:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_A_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IX_A_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IX_A_LIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IX_A_LIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_IY_A_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_IY_A_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
msg_IY_A_LIL_BANK0:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,030h,00Dh,00Ah,024h
msg_IY_A_LIL_BANK2:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_CB_A_LIL_LEN:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_CB_A_LIL_NEXT:
    db 041h,044h,04Ch,033h,032h,050h,020h,046h,041h,049h,04Ch,020h,043h,042h,05Fh,041h,05Fh,04Ch,049h,04Ch,05Fh,04Eh,045h,058h,054h,00Dh,00Ah,024h
scratch:
    db 000h
snap_hi:
    db 000h
snap_bc:
    db 000h,000h,000h
snap_de:
    db 000h,000h,000h
