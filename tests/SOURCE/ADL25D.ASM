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
; PREFLIGHT
    db 0DBh,0A8h,02Fh
    db 032h
    dw scratch
    db 000h
    db 032h
    dw scratch
    db 002h
    db 001h,0A8h,001h,012h
    db 021h
    dw scratch
    db 002h
    db 0EDh,084h
    db 0DBh,0A8h,057h
    db 03Ah
    dw scratch
    db 002h
    db 0BAh
    db 040h,0C3h
    dw check1
check1:
    db 0C2h
    dw fail_PREFLIGHT
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; ALIAS
    db 03Ah
    dw scratch
    db 000h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check2
check2:
    db 0C2h
    dw fail_ALIAS
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; INI2
    db 0DBh,0A8h,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,0A8h,001h,012h
    db 011h,0A8h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,084h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check3
check3:
    db 0C2h
    dw fail_INI2_Z
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; INI2_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,000h,0C2h
    dw fail_INI2_HL0
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; INI2_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,000h,0C2h
    dw fail_INI2_HL1
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; INI2_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,002h,0C2h
    dw fail_INI2_HL2
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; INI2_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,0A9h,0C2h
    dw fail_INI2_BC0
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; INI2_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,000h,0C2h
    dw fail_INI2_BC1
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; INI2_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,012h,0C2h
    dw fail_INI2_BC2
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; INI2_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,0A8h,0C2h
    dw fail_INI2_DE0
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; INI2_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,012h,0C2h
    dw fail_INI2_DE1
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; INI2_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,012h,0C2h
    dw fail_INI2_DE2
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; INI2_DATA
    db 0DBh,0A8h,057h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check13
check13:
    db 0C2h
    dw fail_INI2_DATA0
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IND2
    db 0DBh,0A8h,02Fh
    db 032h,000h,000h,002h
    db 001h,0A8h,001h,012h
    db 011h,0A8h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,08Ch
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check14
check14:
    db 0C2h
    dw fail_IND2_Z
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; IND2_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,0FFh,0C2h
    dw fail_IND2_HL0
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IND2_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,0FFh,0C2h
    dw fail_IND2_HL1
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; IND2_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,001h,0C2h
    dw fail_IND2_HL2
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; IND2_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,0A7h,0C2h
    dw fail_IND2_BC0
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IND2_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,000h,0C2h
    dw fail_IND2_BC1
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IND2_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,012h,0C2h
    dw fail_IND2_BC2
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IND2_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,0A8h,0C2h
    dw fail_IND2_DE0
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IND2_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,012h,0C2h
    dw fail_IND2_DE1
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IND2_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,012h,0C2h
    dw fail_IND2_DE2
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IND2_DATA
    db 0DBh,0A8h,057h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check24
check24:
    db 0C2h
    dw fail_IND2_DATA0
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; OUTI2
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,0A0h,001h,012h
    db 011h,0A0h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0A4h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check25
check25:
    db 0C2h
    dw fail_OUTI2_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,000h,0C2h
    dw fail_OUTI2_N
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; OUTI2_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,000h,0C2h
    dw fail_OUTI2_HL0
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; OUTI2_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,000h,0C2h
    dw fail_OUTI2_HL1
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; OUTI2_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,002h,0C2h
    dw fail_OUTI2_HL2
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; OUTI2_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,0A1h,0C2h
    dw fail_OUTI2_BC0
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; OUTI2_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,000h,0C2h
    dw fail_OUTI2_BC1
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; OUTI2_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,012h,0C2h
    dw fail_OUTI2_BC2
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; OUTI2_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,0A0h,0C2h
    dw fail_OUTI2_DE0
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; OUTI2_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check33
check33:
    db 0FEh,012h,0C2h
    dw fail_OUTI2_DE1
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; OUTI2_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,012h,0C2h
    dw fail_OUTI2_DE2
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; OUTD2
    db 03Eh,080h
    db 032h,000h,000h,002h
    db 001h,0A0h,001h,012h
    db 011h,0A0h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,0ACh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check35
check35:
    db 0C2h
    dw fail_OUTD2_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,002h,0C2h
    dw fail_OUTD2_N
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; OUTD2_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,0FFh,0C2h
    dw fail_OUTD2_HL0
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; OUTD2_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,0FFh,0C2h
    dw fail_OUTD2_HL1
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; OUTD2_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,001h,0C2h
    dw fail_OUTD2_HL2
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; OUTD2_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check39
check39:
    db 0FEh,09Fh,0C2h
    dw fail_OUTD2_BC0
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; OUTD2_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check40
check40:
    db 0FEh,000h,0C2h
    dw fail_OUTD2_BC1
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; OUTD2_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check41
check41:
    db 0FEh,012h,0C2h
    dw fail_OUTD2_BC2
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; OUTD2_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check42
check42:
    db 0FEh,0A0h,0C2h
    dw fail_OUTD2_DE0
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; OUTD2_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check43
check43:
    db 0FEh,012h,0C2h
    dw fail_OUTD2_DE1
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; OUTD2_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check44
check44:
    db 0FEh,012h,0C2h
    dw fail_OUTD2_DE2
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; INI2R
    db 0DBh,0A8h,02Fh
    db 032h,0FFh,0FFh,001h
    db 0DBh,0A8h,02Fh
    db 032h,000h,000h,002h
    db 001h,002h,000h,000h
    db 011h,0A8h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,094h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check45
check45:
    db 0C2h
    dw fail_INI2R_Z
    db 0F3h,05Bh,0C3h
    dw step46
    db 000h
step46:
; INI2R_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check46
check46:
    db 0FEh,001h,0C2h
    dw fail_INI2R_HL0
    db 0F3h,05Bh,0C3h
    dw step47
    db 000h
step47:
; INI2R_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check47
check47:
    db 0FEh,000h,0C2h
    dw fail_INI2R_HL1
    db 0F3h,05Bh,0C3h
    dw step48
    db 000h
step48:
; INI2R_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check48
check48:
    db 0FEh,002h,0C2h
    dw fail_INI2R_HL2
    db 0F3h,05Bh,0C3h
    dw step49
    db 000h
step49:
; INI2R_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check49
check49:
    db 0FEh,000h,0C2h
    dw fail_INI2R_BC0
    db 0F3h,05Bh,0C3h
    dw step50
    db 000h
step50:
; INI2R_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check50
check50:
    db 0FEh,000h,0C2h
    dw fail_INI2R_BC1
    db 0F3h,05Bh,0C3h
    dw step51
    db 000h
step51:
; INI2R_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check51
check51:
    db 0FEh,000h,0C2h
    dw fail_INI2R_BC2
    db 0F3h,05Bh,0C3h
    dw step52
    db 000h
step52:
; INI2R_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check52
check52:
    db 0FEh,0AAh,0C2h
    dw fail_INI2R_DE0
    db 0F3h,05Bh,0C3h
    dw step53
    db 000h
step53:
; INI2R_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check53
check53:
    db 0FEh,012h,0C2h
    dw fail_INI2R_DE1
    db 0F3h,05Bh,0C3h
    dw step54
    db 000h
step54:
; INI2R_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check54
check54:
    db 0FEh,012h,0C2h
    dw fail_INI2R_DE2
    db 0F3h,05Bh,0C3h
    dw step55
    db 000h
step55:
; INI2R_DATA
    db 0DBh,0A8h,057h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check55
check55:
    db 0C2h
    dw fail_INI2R_DATA0
    db 0F3h,05Bh,0C3h
    dw step56
    db 000h
step56:
; IND2R
    db 0DBh,0A8h,02Fh
    db 032h,000h,000h,002h
    db 0DBh,0A8h,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,002h,000h,000h
    db 011h,0A9h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,09Ch
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check56
check56:
    db 0C2h
    dw fail_IND2R_Z
    db 0F3h,05Bh,0C3h
    dw step57
    db 000h
step57:
; IND2R_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check57
check57:
    db 0FEh,0FEh,0C2h
    dw fail_IND2R_HL0
    db 0F3h,05Bh,0C3h
    dw step58
    db 000h
step58:
; IND2R_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check58
check58:
    db 0FEh,0FFh,0C2h
    dw fail_IND2R_HL1
    db 0F3h,05Bh,0C3h
    dw step59
    db 000h
step59:
; IND2R_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check59
check59:
    db 0FEh,001h,0C2h
    dw fail_IND2R_HL2
    db 0F3h,05Bh,0C3h
    dw step60
    db 000h
step60:
; IND2R_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check60
check60:
    db 0FEh,000h,0C2h
    dw fail_IND2R_BC0
    db 0F3h,05Bh,0C3h
    dw step61
    db 000h
step61:
; IND2R_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check61
check61:
    db 0FEh,000h,0C2h
    dw fail_IND2R_BC1
    db 0F3h,05Bh,0C3h
    dw step62
    db 000h
step62:
; IND2R_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check62
check62:
    db 0FEh,000h,0C2h
    dw fail_IND2R_BC2
    db 0F3h,05Bh,0C3h
    dw step63
    db 000h
step63:
; IND2R_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check63
check63:
    db 0FEh,0A7h,0C2h
    dw fail_IND2R_DE0
    db 0F3h,05Bh,0C3h
    dw step64
    db 000h
step64:
; IND2R_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check64
check64:
    db 0FEh,012h,0C2h
    dw fail_IND2R_DE1
    db 0F3h,05Bh,0C3h
    dw step65
    db 000h
step65:
; IND2R_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check65
check65:
    db 0FEh,012h,0C2h
    dw fail_IND2R_DE2
    db 0F3h,05Bh,0C3h
    dw step66
    db 000h
step66:
; IND2R_DATA
    db 0DBh,0A8h,057h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check66
check66:
    db 0C2h
    dw fail_IND2R_DATA1
    db 0F3h,05Bh,0C3h
    dw step67
    db 000h
step67:
; OTI2R
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,001h,000h,000h
    db 011h,0A0h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0B4h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check67
check67:
    db 0C2h
    dw fail_OTI2R_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,000h,0C2h
    dw fail_OTI2R_N
    db 0F3h,05Bh,0C3h
    dw step68
    db 000h
step68:
; OTI2R_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check68
check68:
    db 0FEh,000h,0C2h
    dw fail_OTI2R_HL0
    db 0F3h,05Bh,0C3h
    dw step69
    db 000h
step69:
; OTI2R_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check69
check69:
    db 0FEh,000h,0C2h
    dw fail_OTI2R_HL1
    db 0F3h,05Bh,0C3h
    dw step70
    db 000h
step70:
; OTI2R_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check70
check70:
    db 0FEh,002h,0C2h
    dw fail_OTI2R_HL2
    db 0F3h,05Bh,0C3h
    dw step71
    db 000h
step71:
; OTI2R_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check71
check71:
    db 0FEh,000h,0C2h
    dw fail_OTI2R_BC0
    db 0F3h,05Bh,0C3h
    dw step72
    db 000h
step72:
; OTI2R_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check72
check72:
    db 0FEh,000h,0C2h
    dw fail_OTI2R_BC1
    db 0F3h,05Bh,0C3h
    dw step73
    db 000h
step73:
; OTI2R_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check73
check73:
    db 0FEh,000h,0C2h
    dw fail_OTI2R_BC2
    db 0F3h,05Bh,0C3h
    dw step74
    db 000h
step74:
; OTI2R_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check74
check74:
    db 0FEh,0A1h,0C2h
    dw fail_OTI2R_DE0
    db 0F3h,05Bh,0C3h
    dw step75
    db 000h
step75:
; OTI2R_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check75
check75:
    db 0FEh,012h,0C2h
    dw fail_OTI2R_DE1
    db 0F3h,05Bh,0C3h
    dw step76
    db 000h
step76:
; OTI2R_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check76
check76:
    db 0FEh,012h,0C2h
    dw fail_OTI2R_DE2
    db 0F3h,05Bh,0C3h
    dw step77
    db 000h
step77:
; OTD2R
    db 03Eh,080h
    db 032h,000h,000h,002h
    db 001h,001h,000h,000h
    db 011h,0A0h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,0BCh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check77
check77:
    db 0C2h
    dw fail_OTD2R_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,002h,0C2h
    dw fail_OTD2R_N
    db 0F3h,05Bh,0C3h
    dw step78
    db 000h
step78:
; OTD2R_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check78
check78:
    db 0FEh,0FFh,0C2h
    dw fail_OTD2R_HL0
    db 0F3h,05Bh,0C3h
    dw step79
    db 000h
step79:
; OTD2R_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check79
check79:
    db 0FEh,0FFh,0C2h
    dw fail_OTD2R_HL1
    db 0F3h,05Bh,0C3h
    dw step80
    db 000h
step80:
; OTD2R_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check80
check80:
    db 0FEh,001h,0C2h
    dw fail_OTD2R_HL2
    db 0F3h,05Bh,0C3h
    dw step81
    db 000h
step81:
; OTD2R_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check81
check81:
    db 0FEh,000h,0C2h
    dw fail_OTD2R_BC0
    db 0F3h,05Bh,0C3h
    dw step82
    db 000h
step82:
; OTD2R_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check82
check82:
    db 0FEh,000h,0C2h
    dw fail_OTD2R_BC1
    db 0F3h,05Bh,0C3h
    dw step83
    db 000h
step83:
; OTD2R_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check83
check83:
    db 0FEh,000h,0C2h
    dw fail_OTD2R_BC2
    db 0F3h,05Bh,0C3h
    dw step84
    db 000h
step84:
; OTD2R_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check84
check84:
    db 0FEh,09Fh,0C2h
    dw fail_OTD2R_DE0
    db 0F3h,05Bh,0C3h
    dw step85
    db 000h
step85:
; OTD2R_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check85
check85:
    db 0FEh,012h,0C2h
    dw fail_OTD2R_DE1
    db 0F3h,05Bh,0C3h
    dw step86
    db 000h
step86:
; OTD2R_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check86
check86:
    db 0FEh,012h,0C2h
    dw fail_OTD2R_DE2
    db 0F3h,05Bh,0C3h
    dw step87
    db 000h
step87:
; INIRX
    db 0DBh,0A8h,02Fh
    db 032h,0FFh,0FFh,001h
    db 0DBh,0A8h,02Fh
    db 032h,000h,000h,002h
    db 001h,002h,000h,000h
    db 011h,0A8h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0C2h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check87
check87:
    db 0C2h
    dw fail_INIRX_Z
    db 0F3h,05Bh,0C3h
    dw step88
    db 000h
step88:
; INIRX_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check88
check88:
    db 0FEh,001h,0C2h
    dw fail_INIRX_HL0
    db 0F3h,05Bh,0C3h
    dw step89
    db 000h
step89:
; INIRX_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check89
check89:
    db 0FEh,000h,0C2h
    dw fail_INIRX_HL1
    db 0F3h,05Bh,0C3h
    dw step90
    db 000h
step90:
; INIRX_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check90
check90:
    db 0FEh,002h,0C2h
    dw fail_INIRX_HL2
    db 0F3h,05Bh,0C3h
    dw step91
    db 000h
step91:
; INIRX_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check91
check91:
    db 0FEh,000h,0C2h
    dw fail_INIRX_BC0
    db 0F3h,05Bh,0C3h
    dw step92
    db 000h
step92:
; INIRX_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check92
check92:
    db 0FEh,000h,0C2h
    dw fail_INIRX_BC1
    db 0F3h,05Bh,0C3h
    dw step93
    db 000h
step93:
; INIRX_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check93
check93:
    db 0FEh,000h,0C2h
    dw fail_INIRX_BC2
    db 0F3h,05Bh,0C3h
    dw step94
    db 000h
step94:
; INIRX_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check94
check94:
    db 0FEh,0A8h,0C2h
    dw fail_INIRX_DE0
    db 0F3h,05Bh,0C3h
    dw step95
    db 000h
step95:
; INIRX_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check95
check95:
    db 0FEh,012h,0C2h
    dw fail_INIRX_DE1
    db 0F3h,05Bh,0C3h
    dw step96
    db 000h
step96:
; INIRX_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check96
check96:
    db 0FEh,012h,0C2h
    dw fail_INIRX_DE2
    db 0F3h,05Bh,0C3h
    dw step97
    db 000h
step97:
; INIRX_DATA
    db 0DBh,0A8h,057h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check97
check97:
    db 0C2h
    dw fail_INIRX_DATA0
    db 0F3h,05Bh,0C3h
    dw step98
    db 000h
step98:
; INIRX_DATA
    db 0DBh,0A8h,057h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check98
check98:
    db 0C2h
    dw fail_INIRX_DATA1
    db 0F3h,05Bh,0C3h
    dw step99
    db 000h
step99:
; INDRX
    db 0DBh,0A8h,02Fh
    db 032h,000h,000h,002h
    db 0DBh,0A8h,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,002h,000h,000h
    db 011h,0A8h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,0CAh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check99
check99:
    db 0C2h
    dw fail_INDRX_Z
    db 0F3h,05Bh,0C3h
    dw step100
    db 000h
step100:
; INDRX_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check100
check100:
    db 0FEh,0FEh,0C2h
    dw fail_INDRX_HL0
    db 0F3h,05Bh,0C3h
    dw step101
    db 000h
step101:
; INDRX_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check101
check101:
    db 0FEh,0FFh,0C2h
    dw fail_INDRX_HL1
    db 0F3h,05Bh,0C3h
    dw step102
    db 000h
step102:
; INDRX_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check102
check102:
    db 0FEh,001h,0C2h
    dw fail_INDRX_HL2
    db 0F3h,05Bh,0C3h
    dw step103
    db 000h
step103:
; INDRX_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check103
check103:
    db 0FEh,000h,0C2h
    dw fail_INDRX_BC0
    db 0F3h,05Bh,0C3h
    dw step104
    db 000h
step104:
; INDRX_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check104
check104:
    db 0FEh,000h,0C2h
    dw fail_INDRX_BC1
    db 0F3h,05Bh,0C3h
    dw step105
    db 000h
step105:
; INDRX_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check105
check105:
    db 0FEh,000h,0C2h
    dw fail_INDRX_BC2
    db 0F3h,05Bh,0C3h
    dw step106
    db 000h
step106:
; INDRX_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check106
check106:
    db 0FEh,0A8h,0C2h
    dw fail_INDRX_DE0
    db 0F3h,05Bh,0C3h
    dw step107
    db 000h
step107:
; INDRX_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check107
check107:
    db 0FEh,012h,0C2h
    dw fail_INDRX_DE1
    db 0F3h,05Bh,0C3h
    dw step108
    db 000h
step108:
; INDRX_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check108
check108:
    db 0FEh,012h,0C2h
    dw fail_INDRX_DE2
    db 0F3h,05Bh,0C3h
    dw step109
    db 000h
step109:
; INDRX_DATA
    db 0DBh,0A8h,057h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check109
check109:
    db 0C2h
    dw fail_INDRX_DATA0
    db 0F3h,05Bh,0C3h
    dw step110
    db 000h
step110:
; INDRX_DATA
    db 0DBh,0A8h,057h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check110
check110:
    db 0C2h
    dw fail_INDRX_DATA1
    db 0F3h,05Bh,0C3h
    dw step111
    db 000h
step111:
; OTIRX
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 001h,002h,000h,000h
    db 011h,0A0h,012h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0C3h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check111
check111:
    db 0C2h
    dw fail_OTIRX_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,000h,0C2h
    dw fail_OTIRX_N
    db 0F3h,05Bh,0C3h
    dw step112
    db 000h
step112:
; OTIRX_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check112
check112:
    db 0FEh,001h,0C2h
    dw fail_OTIRX_HL0
    db 0F3h,05Bh,0C3h
    dw step113
    db 000h
step113:
; OTIRX_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check113
check113:
    db 0FEh,000h,0C2h
    dw fail_OTIRX_HL1
    db 0F3h,05Bh,0C3h
    dw step114
    db 000h
step114:
; OTIRX_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check114
check114:
    db 0FEh,002h,0C2h
    dw fail_OTIRX_HL2
    db 0F3h,05Bh,0C3h
    dw step115
    db 000h
step115:
; OTIRX_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check115
check115:
    db 0FEh,000h,0C2h
    dw fail_OTIRX_BC0
    db 0F3h,05Bh,0C3h
    dw step116
    db 000h
step116:
; OTIRX_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check116
check116:
    db 0FEh,000h,0C2h
    dw fail_OTIRX_BC1
    db 0F3h,05Bh,0C3h
    dw step117
    db 000h
step117:
; OTIRX_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check117
check117:
    db 0FEh,000h,0C2h
    dw fail_OTIRX_BC2
    db 0F3h,05Bh,0C3h
    dw step118
    db 000h
step118:
; OTIRX_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check118
check118:
    db 0FEh,0A0h,0C2h
    dw fail_OTIRX_DE0
    db 0F3h,05Bh,0C3h
    dw step119
    db 000h
step119:
; OTIRX_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check119
check119:
    db 0FEh,012h,0C2h
    dw fail_OTIRX_DE1
    db 0F3h,05Bh,0C3h
    dw step120
    db 000h
step120:
; OTIRX_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check120
check120:
    db 0FEh,012h,0C2h
    dw fail_OTIRX_DE2
    db 0F3h,05Bh,0C3h
    dw step121
    db 000h
step121:
; OTDRX
    db 03Eh,080h
    db 032h,000h,000h,002h
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 001h,002h,000h,000h
    db 011h,0A0h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,0CBh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check121
check121:
    db 0C2h
    dw fail_OTDRX_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,002h,0C2h
    dw fail_OTDRX_N
    db 0F3h,05Bh,0C3h
    dw step122
    db 000h
step122:
; OTDRX_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check122
check122:
    db 0FEh,0FEh,0C2h
    dw fail_OTDRX_HL0
    db 0F3h,05Bh,0C3h
    dw step123
    db 000h
step123:
; OTDRX_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check123
check123:
    db 0FEh,0FFh,0C2h
    dw fail_OTDRX_HL1
    db 0F3h,05Bh,0C3h
    dw step124
    db 000h
step124:
; OTDRX_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check124
check124:
    db 0FEh,001h,0C2h
    dw fail_OTDRX_HL2
    db 0F3h,05Bh,0C3h
    dw step125
    db 000h
step125:
; OTDRX_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check125
check125:
    db 0FEh,000h,0C2h
    dw fail_OTDRX_BC0
    db 0F3h,05Bh,0C3h
    dw step126
    db 000h
step126:
; OTDRX_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check126
check126:
    db 0FEh,000h,0C2h
    dw fail_OTDRX_BC1
    db 0F3h,05Bh,0C3h
    dw step127
    db 000h
step127:
; OTDRX_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check127
check127:
    db 0FEh,000h,0C2h
    dw fail_OTDRX_BC2
    db 0F3h,05Bh,0C3h
    dw step128
    db 000h
step128:
; OTDRX_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check128
check128:
    db 0FEh,0A0h,0C2h
    dw fail_OTDRX_DE0
    db 0F3h,05Bh,0C3h
    dw step129
    db 000h
step129:
; OTDRX_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check129
check129:
    db 0FEh,012h,0C2h
    dw fail_OTDRX_DE1
    db 0F3h,05Bh,0C3h
    dw step130
    db 000h
step130:
; OTDRX_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check130
check130:
    db 0FEh,012h,0C2h
    dw fail_OTDRX_DE2
    db 0F3h,05Bh,0C3h
    dw step131
    db 000h
step131:
; BC24
    db 03Eh,000h
    db 032h,000h,000h,003h
    db 001h,001h,000h,001h
    db 011h,0A0h,012h,012h
    db 021h,000h,000h,002h
    db 0EDh,0C3h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check131
check131:
    db 0C2h
    dw fail_BC24_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,000h,0C2h
    dw fail_BC24_N
    db 0F3h,05Bh,0C3h
    dw step132
    db 000h
step132:
; BC24_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check132
check132:
    db 0FEh,000h,0C2h
    dw fail_BC24_BC0
    db 0F3h,05Bh,0C3h
    dw step133
    db 000h
step133:
; BC24_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check133
check133:
    db 0FEh,000h,0C2h
    dw fail_BC24_BC1
    db 0F3h,05Bh,0C3h
    dw step134
    db 000h
step134:
; BC24_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check134
check134:
    db 0FEh,000h,0C2h
    dw fail_BC24_BC2
    db 0F3h,05Bh,0C3h
    dw step135
    db 000h
step135:
; BC24_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check135
check135:
    db 0FEh,001h,0C2h
    dw fail_BC24_HL0
    db 0F3h,05Bh,0C3h
    dw step136
    db 000h
step136:
; BC24_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check136
check136:
    db 0FEh,000h,0C2h
    dw fail_BC24_HL1
    db 0F3h,05Bh,0C3h
    dw step137
    db 000h
step137:
; BC24_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check137
check137:
    db 0FEh,003h,0C2h
    dw fail_BC24_HL2
    db 0F3h,05Bh,0C3h
    dw step138
    db 000h
step138:
; BC24_DE0
    db 03Ah,026h,084h,002h
    db 040h,0C3h
    dw check138
check138:
    db 0FEh,0A0h,0C2h
    dw fail_BC24_DE0
    db 0F3h,05Bh,0C3h
    dw step139
    db 000h
step139:
; BC24_DE1
    db 03Ah,027h,084h,002h
    db 040h,0C3h
    dw check139
check139:
    db 0FEh,012h,0C2h
    dw fail_BC24_DE1
    db 0F3h,05Bh,0C3h
    dw step140
    db 000h
step140:
; BC24_DE2
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check140
check140:
    db 0FEh,012h,0C2h
    dw fail_BC24_DE2
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PREFLIGHT:
    db 0FBh
    db 011h
    dw msg_PREFLIGHT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ALIAS:
    db 0FBh
    db 011h
    dw msg_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_Z:
    db 0FBh
    db 011h
    dw msg_INI2_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_HL0:
    db 0FBh
    db 011h
    dw msg_INI2_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_HL1:
    db 0FBh
    db 011h
    dw msg_INI2_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_HL2:
    db 0FBh
    db 011h
    dw msg_INI2_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_BC0:
    db 0FBh
    db 011h
    dw msg_INI2_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_BC1:
    db 0FBh
    db 011h
    dw msg_INI2_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_BC2:
    db 0FBh
    db 011h
    dw msg_INI2_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_DE0:
    db 0FBh
    db 011h
    dw msg_INI2_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_DE1:
    db 0FBh
    db 011h
    dw msg_INI2_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_DE2:
    db 0FBh
    db 011h
    dw msg_INI2_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2_DATA0:
    db 0FBh
    db 011h
    dw msg_INI2_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_Z:
    db 0FBh
    db 011h
    dw msg_IND2_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_HL0:
    db 0FBh
    db 011h
    dw msg_IND2_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_HL1:
    db 0FBh
    db 011h
    dw msg_IND2_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_HL2:
    db 0FBh
    db 011h
    dw msg_IND2_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_BC0:
    db 0FBh
    db 011h
    dw msg_IND2_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_BC1:
    db 0FBh
    db 011h
    dw msg_IND2_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_BC2:
    db 0FBh
    db 011h
    dw msg_IND2_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_DE0:
    db 0FBh
    db 011h
    dw msg_IND2_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_DE1:
    db 0FBh
    db 011h
    dw msg_IND2_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_DE2:
    db 0FBh
    db 011h
    dw msg_IND2_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2_DATA0:
    db 0FBh
    db 011h
    dw msg_IND2_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_Z:
    db 0FBh
    db 011h
    dw msg_OUTI2_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_N:
    db 0FBh
    db 011h
    dw msg_OUTI2_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_HL0:
    db 0FBh
    db 011h
    dw msg_OUTI2_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_HL1:
    db 0FBh
    db 011h
    dw msg_OUTI2_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_HL2:
    db 0FBh
    db 011h
    dw msg_OUTI2_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_BC0:
    db 0FBh
    db 011h
    dw msg_OUTI2_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_BC1:
    db 0FBh
    db 011h
    dw msg_OUTI2_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_BC2:
    db 0FBh
    db 011h
    dw msg_OUTI2_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_DE0:
    db 0FBh
    db 011h
    dw msg_OUTI2_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_DE1:
    db 0FBh
    db 011h
    dw msg_OUTI2_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI2_DE2:
    db 0FBh
    db 011h
    dw msg_OUTI2_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_Z:
    db 0C3h
    dw diag_outd2
    db 000h,000h,000h,000h,000h,000h,000h,000h,000h
fail_OUTD2_N:
    db 0FBh
    db 011h
    dw msg_OUTD2_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_HL0:
    db 0FBh
    db 011h
    dw msg_OUTD2_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_HL1:
    db 0FBh
    db 011h
    dw msg_OUTD2_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_HL2:
    db 0FBh
    db 011h
    dw msg_OUTD2_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_BC0:
    db 0FBh
    db 011h
    dw msg_OUTD2_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_BC1:
    db 0FBh
    db 011h
    dw msg_OUTD2_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_BC2:
    db 0FBh
    db 011h
    dw msg_OUTD2_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_DE0:
    db 0FBh
    db 011h
    dw msg_OUTD2_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_DE1:
    db 0FBh
    db 011h
    dw msg_OUTD2_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD2_DE2:
    db 0FBh
    db 011h
    dw msg_OUTD2_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_Z:
    db 0FBh
    db 011h
    dw msg_INI2R_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_HL0:
    db 0FBh
    db 011h
    dw msg_INI2R_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_HL1:
    db 0FBh
    db 011h
    dw msg_INI2R_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_HL2:
    db 0FBh
    db 011h
    dw msg_INI2R_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_BC0:
    db 0FBh
    db 011h
    dw msg_INI2R_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_BC1:
    db 0FBh
    db 011h
    dw msg_INI2R_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_BC2:
    db 0FBh
    db 011h
    dw msg_INI2R_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_DE0:
    db 0FBh
    db 011h
    dw msg_INI2R_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_DE1:
    db 0FBh
    db 011h
    dw msg_INI2R_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_DE2:
    db 0FBh
    db 011h
    dw msg_INI2R_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI2R_DATA0:
    db 0FBh
    db 011h
    dw msg_INI2R_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_Z:
    db 0FBh
    db 011h
    dw msg_IND2R_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_HL0:
    db 0FBh
    db 011h
    dw msg_IND2R_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_HL1:
    db 0FBh
    db 011h
    dw msg_IND2R_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_HL2:
    db 0FBh
    db 011h
    dw msg_IND2R_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_BC0:
    db 0FBh
    db 011h
    dw msg_IND2R_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_BC1:
    db 0FBh
    db 011h
    dw msg_IND2R_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_BC2:
    db 0FBh
    db 011h
    dw msg_IND2R_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_DE0:
    db 0FBh
    db 011h
    dw msg_IND2R_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_DE1:
    db 0FBh
    db 011h
    dw msg_IND2R_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_DE2:
    db 0FBh
    db 011h
    dw msg_IND2R_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND2R_DATA1:
    db 0FBh
    db 011h
    dw msg_IND2R_DATA1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_Z:
    db 0FBh
    db 011h
    dw msg_OTI2R_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_N:
    db 0FBh
    db 011h
    dw msg_OTI2R_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_HL0:
    db 0FBh
    db 011h
    dw msg_OTI2R_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_HL1:
    db 0FBh
    db 011h
    dw msg_OTI2R_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_HL2:
    db 0FBh
    db 011h
    dw msg_OTI2R_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_BC0:
    db 0FBh
    db 011h
    dw msg_OTI2R_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_BC1:
    db 0FBh
    db 011h
    dw msg_OTI2R_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_BC2:
    db 0FBh
    db 011h
    dw msg_OTI2R_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_DE0:
    db 0FBh
    db 011h
    dw msg_OTI2R_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_DE1:
    db 0FBh
    db 011h
    dw msg_OTI2R_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTI2R_DE2:
    db 0FBh
    db 011h
    dw msg_OTI2R_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_Z:
    db 0FBh
    db 011h
    dw msg_OTD2R_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_N:
    db 0FBh
    db 011h
    dw msg_OTD2R_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_HL0:
    db 0FBh
    db 011h
    dw msg_OTD2R_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_HL1:
    db 0FBh
    db 011h
    dw msg_OTD2R_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_HL2:
    db 0FBh
    db 011h
    dw msg_OTD2R_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_BC0:
    db 0FBh
    db 011h
    dw msg_OTD2R_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_BC1:
    db 0FBh
    db 011h
    dw msg_OTD2R_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_BC2:
    db 0FBh
    db 011h
    dw msg_OTD2R_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_DE0:
    db 0FBh
    db 011h
    dw msg_OTD2R_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_DE1:
    db 0FBh
    db 011h
    dw msg_OTD2R_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTD2R_DE2:
    db 0FBh
    db 011h
    dw msg_OTD2R_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_Z:
    db 0FBh
    db 011h
    dw msg_INIRX_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_HL0:
    db 0FBh
    db 011h
    dw msg_INIRX_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_HL1:
    db 0FBh
    db 011h
    dw msg_INIRX_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_HL2:
    db 0FBh
    db 011h
    dw msg_INIRX_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_BC0:
    db 0FBh
    db 011h
    dw msg_INIRX_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_BC1:
    db 0FBh
    db 011h
    dw msg_INIRX_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_BC2:
    db 0FBh
    db 011h
    dw msg_INIRX_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_DE0:
    db 0FBh
    db 011h
    dw msg_INIRX_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_DE1:
    db 0FBh
    db 011h
    dw msg_INIRX_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_DE2:
    db 0FBh
    db 011h
    dw msg_INIRX_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_DATA0:
    db 0FBh
    db 011h
    dw msg_INIRX_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIRX_DATA1:
    db 0FBh
    db 011h
    dw msg_INIRX_DATA1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_Z:
    db 0FBh
    db 011h
    dw msg_INDRX_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_HL0:
    db 0FBh
    db 011h
    dw msg_INDRX_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_HL1:
    db 0FBh
    db 011h
    dw msg_INDRX_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_HL2:
    db 0FBh
    db 011h
    dw msg_INDRX_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_BC0:
    db 0FBh
    db 011h
    dw msg_INDRX_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_BC1:
    db 0FBh
    db 011h
    dw msg_INDRX_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_BC2:
    db 0FBh
    db 011h
    dw msg_INDRX_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_DE0:
    db 0FBh
    db 011h
    dw msg_INDRX_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_DE1:
    db 0FBh
    db 011h
    dw msg_INDRX_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_DE2:
    db 0FBh
    db 011h
    dw msg_INDRX_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_DATA0:
    db 0FBh
    db 011h
    dw msg_INDRX_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDRX_DATA1:
    db 0FBh
    db 011h
    dw msg_INDRX_DATA1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_Z:
    db 0FBh
    db 011h
    dw msg_OTIRX_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_N:
    db 0FBh
    db 011h
    dw msg_OTIRX_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_HL0:
    db 0FBh
    db 011h
    dw msg_OTIRX_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_HL1:
    db 0FBh
    db 011h
    dw msg_OTIRX_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_HL2:
    db 0FBh
    db 011h
    dw msg_OTIRX_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_BC0:
    db 0FBh
    db 011h
    dw msg_OTIRX_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_BC1:
    db 0FBh
    db 011h
    dw msg_OTIRX_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_BC2:
    db 0FBh
    db 011h
    dw msg_OTIRX_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_DE0:
    db 0FBh
    db 011h
    dw msg_OTIRX_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_DE1:
    db 0FBh
    db 011h
    dw msg_OTIRX_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIRX_DE2:
    db 0FBh
    db 011h
    dw msg_OTIRX_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_Z:
    db 0FBh
    db 011h
    dw msg_OTDRX_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_N:
    db 0FBh
    db 011h
    dw msg_OTDRX_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_HL0:
    db 0FBh
    db 011h
    dw msg_OTDRX_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_HL1:
    db 0FBh
    db 011h
    dw msg_OTDRX_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_HL2:
    db 0FBh
    db 011h
    dw msg_OTDRX_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_BC0:
    db 0FBh
    db 011h
    dw msg_OTDRX_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_BC1:
    db 0FBh
    db 011h
    dw msg_OTDRX_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_BC2:
    db 0FBh
    db 011h
    dw msg_OTDRX_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_DE0:
    db 0FBh
    db 011h
    dw msg_OTDRX_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_DE1:
    db 0FBh
    db 011h
    dw msg_OTDRX_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDRX_DE2:
    db 0FBh
    db 011h
    dw msg_OTDRX_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_Z:
    db 0FBh
    db 011h
    dw msg_BC24_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_N:
    db 0FBh
    db 011h
    dw msg_BC24_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_BC0:
    db 0FBh
    db 011h
    dw msg_BC24_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_BC1:
    db 0FBh
    db 011h
    dw msg_BC24_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_BC2:
    db 0FBh
    db 011h
    dw msg_BC24_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_HL0:
    db 0FBh
    db 011h
    dw msg_BC24_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_HL1:
    db 0FBh
    db 011h
    dw msg_BC24_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_HL2:
    db 0FBh
    db 011h
    dw msg_BC24_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_DE0:
    db 0FBh
    db 011h
    dw msg_BC24_DE0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_DE1:
    db 0FBh
    db 011h
    dw msg_BC24_DE1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC24_DE2:
    db 0FBh
    db 011h
    dw msg_BC24_DE2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,035h,049h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,035h,049h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_PREFLIGHT:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,050h,052h,045h,046h,04Ch,049h,047h,048h,054h,00Dh,00Ah,024h
msg_ALIAS:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_INI2_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,05Ah,00Dh,00Ah,024h
msg_INI2_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INI2_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INI2_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INI2_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INI2_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INI2_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INI2_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_INI2_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_INI2_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INI2_DATA0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_IND2_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,05Ah,00Dh,00Ah,024h
msg_IND2_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_IND2_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_IND2_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_IND2_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_IND2_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_IND2_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_IND2_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_IND2_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_IND2_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_IND2_DATA0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_OUTI2_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,05Ah,00Dh,00Ah,024h
msg_OUTI2_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,04Eh,00Dh,00Ah,024h
msg_OUTI2_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OUTI2_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OUTI2_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OUTI2_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OUTI2_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OUTI2_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OUTI2_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OUTI2_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OUTI2_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,032h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_OUTD2_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,05Ah,00Dh,00Ah,024h
msg_OUTD2_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,04Eh,00Dh,00Ah,024h
msg_OUTD2_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OUTD2_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OUTD2_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OUTD2_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OUTD2_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OUTD2_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OUTD2_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OUTD2_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OUTD2_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INI2R_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_INI2R_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INI2R_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INI2R_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INI2R_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INI2R_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INI2R_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INI2R_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_INI2R_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_INI2R_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INI2R_DATA0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,032h,052h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_IND2R_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_IND2R_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_IND2R_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_IND2R_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_IND2R_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_IND2R_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_IND2R_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_IND2R_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_IND2R_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_IND2R_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_IND2R_DATA1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,032h,052h,05Fh,044h,041h,054h,041h,031h,00Dh,00Ah,024h
msg_OTI2R_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_OTI2R_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,04Eh,00Dh,00Ah,024h
msg_OTI2R_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTI2R_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTI2R_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTI2R_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTI2R_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTI2R_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTI2R_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OTI2R_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OTI2R_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,032h,052h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_OTD2R_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_OTD2R_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,04Eh,00Dh,00Ah,024h
msg_OTD2R_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTD2R_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTD2R_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTD2R_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTD2R_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTD2R_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTD2R_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OTD2R_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OTD2R_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,032h,052h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INIRX_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,05Ah,00Dh,00Ah,024h
msg_INIRX_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INIRX_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INIRX_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INIRX_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INIRX_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INIRX_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INIRX_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_INIRX_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_INIRX_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INIRX_DATA0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_INIRX_DATA1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,058h,05Fh,044h,041h,054h,041h,031h,00Dh,00Ah,024h
msg_INDRX_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,05Ah,00Dh,00Ah,024h
msg_INDRX_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INDRX_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INDRX_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INDRX_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INDRX_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INDRX_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INDRX_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_INDRX_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_INDRX_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_INDRX_DATA0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_INDRX_DATA1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,058h,05Fh,044h,041h,054h,041h,031h,00Dh,00Ah,024h
msg_OTIRX_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,05Ah,00Dh,00Ah,024h
msg_OTIRX_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,04Eh,00Dh,00Ah,024h
msg_OTIRX_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTIRX_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTIRX_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTIRX_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTIRX_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTIRX_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTIRX_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OTIRX_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OTIRX_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,058h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_OTDRX_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,05Ah,00Dh,00Ah,024h
msg_OTDRX_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,04Eh,00Dh,00Ah,024h
msg_OTDRX_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTDRX_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTDRX_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTDRX_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTDRX_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTDRX_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTDRX_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_OTDRX_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_OTDRX_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,058h,05Fh,044h,045h,032h,00Dh,00Ah,024h
msg_BC24_Z:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,05Ah,00Dh,00Ah,024h
msg_BC24_N:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,04Eh,00Dh,00Ah,024h
msg_BC24_BC0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_BC24_BC1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_BC24_BC2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_BC24_HL0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_BC24_HL1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_BC24_HL2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_BC24_DE0:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,044h,045h,030h,00Dh,00Ah,024h
msg_BC24_DE1:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,044h,045h,031h,00Dh,00Ah,024h
msg_BC24_DE2:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,042h,043h,032h,034h,05Fh,044h,045h,032h,00Dh,00Ah,024h
scratch:
    db 000h

; Diagnostic reached in short mode; preserve F before any arithmetic.
diag_outd2:
    db 0F5h,0E1h,07Dh
    db 032h
    dw diag_f
    db 0F3h,05Bh,0C3h
    dw diag_native
    db 000h
diag_native:
    db 03Ah,020h,084h,002h
    db 032h
    dw diag_values+0
    db 000h
    db 03Ah,021h,084h,002h
    db 032h
    dw diag_values+1
    db 000h
    db 03Ah,022h,084h,002h
    db 032h
    dw diag_values+2
    db 000h
    db 03Ah,023h,084h,002h
    db 032h
    dw diag_values+3
    db 000h
    db 03Ah,024h,084h,002h
    db 032h
    dw diag_values+4
    db 000h
    db 03Ah,025h,084h,002h
    db 032h
    dw diag_values+5
    db 000h
    db 03Ah,026h,084h,002h
    db 032h
    dw diag_values+6
    db 000h
    db 03Ah,027h,084h,002h
    db 032h
    dw diag_values+7
    db 000h
    db 03Ah,028h,084h,002h
    db 032h
    dw diag_values+8
    db 000h
    db 040h,0C3h
    dw diag_short
diag_short:
    db 03Ah
    dw diag_f
    db 021h
    dw diag_msg+22
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+2
    db 021h
    dw diag_msg+28
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+1
    db 021h
    dw diag_msg+30
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+0
    db 021h
    dw diag_msg+32
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+5
    db 021h
    dw diag_msg+38
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+4
    db 021h
    dw diag_msg+40
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+3
    db 021h
    dw diag_msg+42
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+8
    db 021h
    dw diag_msg+48
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+7
    db 021h
    dw diag_msg+50
    db 0CDh
    dw diag_hexbyte
    db 03Ah
    dw diag_values+6
    db 021h
    dw diag_msg+52
    db 0CDh
    dw diag_hexbyte
    db 0FBh
    db 011h
    dw diag_msg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
diag_hexbyte:
    db 0F5h,00Fh,00Fh,00Fh,00Fh
    db 0CDh
    dw diag_hexnib
    db 0F1h
diag_hexnib:
    db 0E6h,00Fh,0FEh,00Ah,038h,002h,0C6h,007h,0C6h,030h,077h,023h,0C9h
diag_f:
    db 000h
diag_values:
    db 000h,000h,000h,000h,000h,000h,000h,000h,000h
diag_msg:
    db 041h,044h,04Ch,032h,035h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,032h,05Fh,05Ah,020h,046h,03Dh,05Fh,05Fh,020h,048h,04Ch,03Dh,05Fh,05Fh,05Fh,05Fh,05Fh,05Fh,020h,042h,043h,03Dh,05Fh,05Fh,05Fh,05Fh,05Fh,05Fh,020h,044h,045h,03Dh,05Fh,05Fh,05Fh,05Fh,05Fh,05Fh,00Dh,00Ah,024h
