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
; LDI_S
    db 03Eh,035h
    db 032h
    dw scratch
    db 000h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 000h
    db 03Eh,079h
    db 032h
    dw scratch
    db 002h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h
    dw scratch+1
    db 002h
    db 001h,001h,000h,012h
    db 052h,0EDh,0A0h
    db 040h,0C3h
    dw check1
check1:
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; LDI_S_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 03Ah
    dw scratch+1
    db 000h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,035h,0C2h
    dw fail_LDI_S_DATA
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; LDI_S_ALIAS
    db 03Ah
    dw scratch+1
    db 002h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,000h,0C2h
    dw fail_LDI_S_ALIAS
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; LDI_S_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,000h,0C2h
    dw fail_LDI_S_BC0
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; LDI_S_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,000h,0C2h
    dw fail_LDI_S_BC1
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; LDI_S_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,012h,0C2h
    dw fail_LDI_S_BC2
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; LDI_S_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,002h,0C2h
    dw fail_LDI_S_HLU
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; LDI_S_DEU
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,002h,0C2h
    dw fail_LDI_S_DEU
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; LDI_L
    db 03Eh,035h
    db 032h
    dw scratch
    db 000h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 000h
    db 03Eh,079h
    db 032h
    dw scratch
    db 002h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h
    dw scratch+1
    db 002h
    db 001h,001h,000h,000h
    db 040h,0C3h
    dw check9
check9:
    db 049h,0EDh,0A0h
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; LDI_L_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 03Ah
    dw scratch+1
    db 002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,079h,0C2h
    dw fail_LDI_L_DATA
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; LDI_L_ALIAS
    db 03Ah
    dw scratch+1
    db 000h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,000h,0C2h
    dw fail_LDI_L_ALIAS
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; LDI_L_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,000h,0C2h
    dw fail_LDI_L_BC0
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; LDI_L_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,000h,0C2h
    dw fail_LDI_L_BC1
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; LDI_L_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,000h,0C2h
    dw fail_LDI_L_BC2
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; LDI_L_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,002h,0C2h
    dw fail_LDI_L_HLU
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; LDI_L_DEU
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,002h,0C2h
    dw fail_LDI_L_DEU
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; LDIR_S
    db 03Eh,035h
    db 032h
    dw scratch
    db 000h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 000h
    db 03Eh,079h
    db 032h
    dw scratch
    db 002h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h
    dw scratch+1
    db 002h
    db 001h,001h,000h,000h
    db 052h,0EDh,0B0h
    db 040h,0C3h
    dw check17
check17:
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; LDIR_S_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 03Ah
    dw scratch+1
    db 000h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,035h,0C2h
    dw fail_LDIR_S_DATA
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; LDIR_S_ALIAS
    db 03Ah
    dw scratch+1
    db 002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,000h,0C2h
    dw fail_LDIR_S_ALIAS
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; LDIR_S_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,000h,0C2h
    dw fail_LDIR_S_BC0
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; LDIR_S_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,000h,0C2h
    dw fail_LDIR_S_BC1
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; LDIR_S_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,000h,0C2h
    dw fail_LDIR_S_BC2
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; LDIR_S_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,002h,0C2h
    dw fail_LDIR_S_HLU
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; LDIR_S_DEU
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,002h,0C2h
    dw fail_LDIR_S_DEU
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; LDIR_L
    db 03Eh,035h
    db 032h
    dw scratch
    db 000h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 000h
    db 03Eh,079h
    db 032h
    dw scratch
    db 002h
    db 03Eh,000h
    db 032h
    dw scratch+1
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h
    dw scratch+1
    db 002h
    db 001h,001h,000h,000h
    db 040h,0C3h
    dw check25
check25:
    db 049h,0EDh,0B0h
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; LDIR_L_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 03Ah
    dw scratch+1
    db 002h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,079h,0C2h
    dw fail_LDIR_L_DATA
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; LDIR_L_ALIAS
    db 03Ah
    dw scratch+1
    db 000h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,000h,0C2h
    dw fail_LDIR_L_ALIAS
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; LDIR_L_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,000h,0C2h
    dw fail_LDIR_L_BC0
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; LDIR_L_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,000h,0C2h
    dw fail_LDIR_L_BC1
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; LDIR_L_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,000h,0C2h
    dw fail_LDIR_L_BC2
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; LDIR_L_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,002h,0C2h
    dw fail_LDIR_L_HLU
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; LDIR_L_DEU
    db 03Ah,028h,084h,002h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,002h,0C2h
    dw fail_LDIR_L_DEU
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; INI_S
    db 0DBh,0A8h,02Fh
    db 032h
    dw scratch
    db 000h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h,0A8h,012h,012h
    db 001h,0A8h,001h,012h
    db 052h,0EDh,0A2h
    db 040h,0C3h
    dw check33
check33:
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; INI_S_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 0DBh,0A8h,057h
    db 03Ah
    dw scratch
    db 000h
    db 0BAh
    db 040h,0C3h
    dw check34
check34:
    db 0C2h
    dw fail_INI_S_DATA
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; INI_S_ALIAS
    db 03Ah
    dw scratch
    db 002h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check35
check35:
    db 0C2h
    dw fail_INI_S_ALIAS
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; INI_S_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,0A8h,0C2h
    dw fail_INI_S_BC0
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; INI_S_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,000h,0C2h
    dw fail_INI_S_BC1
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; INI_S_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,012h,0C2h
    dw fail_INI_S_BC2
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; INI_S_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check39
check39:
    db 0FEh,002h,0C2h
    dw fail_INI_S_HLU
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; INI_L
    db 0DBh,0A8h,02Fh
    db 032h
    dw scratch
    db 000h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h,0A8h,012h,012h
    db 001h,0A8h,001h,012h
    db 040h,0C3h
    dw check40
check40:
    db 049h,0EDh,0A2h
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; INI_L_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 0DBh,0A8h,057h
    db 03Ah
    dw scratch
    db 002h
    db 0BAh
    db 040h,0C3h
    dw check41
check41:
    db 0C2h
    dw fail_INI_L_DATA
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; INI_L_ALIAS
    db 03Ah
    dw scratch
    db 000h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check42
check42:
    db 0C2h
    dw fail_INI_L_ALIAS
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; INI_L_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check43
check43:
    db 0FEh,0A8h,0C2h
    dw fail_INI_L_BC0
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; INI_L_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check44
check44:
    db 0FEh,000h,0C2h
    dw fail_INI_L_BC1
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; INI_L_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check45
check45:
    db 0FEh,012h,0C2h
    dw fail_INI_L_BC2
    db 0F3h,05Bh,0C3h
    dw step46
    db 000h
step46:
; INI_L_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check46
check46:
    db 0FEh,002h,0C2h
    dw fail_INI_L_HLU
    db 0F3h,05Bh,0C3h
    dw step47
    db 000h
step47:
; RX_S
    db 0DBh,0A8h,02Fh
    db 032h
    dw scratch
    db 000h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h,0A8h,012h,012h
    db 001h,001h,000h,000h
    db 052h,0EDh,0C2h
    db 040h,0C3h
    dw check47
check47:
    db 0F3h,05Bh,0C3h
    dw step48
    db 000h
step48:
; RX_S_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 0DBh,0A8h,057h
    db 03Ah
    dw scratch
    db 000h
    db 0BAh
    db 040h,0C3h
    dw check48
check48:
    db 0C2h
    dw fail_RX_S_DATA
    db 0F3h,05Bh,0C3h
    dw step49
    db 000h
step49:
; RX_S_ALIAS
    db 03Ah
    dw scratch
    db 002h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check49
check49:
    db 0C2h
    dw fail_RX_S_ALIAS
    db 0F3h,05Bh,0C3h
    dw step50
    db 000h
step50:
; RX_S_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check50
check50:
    db 0FEh,000h,0C2h
    dw fail_RX_S_BC0
    db 0F3h,05Bh,0C3h
    dw step51
    db 000h
step51:
; RX_S_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check51
check51:
    db 0FEh,000h,0C2h
    dw fail_RX_S_BC1
    db 0F3h,05Bh,0C3h
    dw step52
    db 000h
step52:
; RX_S_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check52
check52:
    db 0FEh,000h,0C2h
    dw fail_RX_S_BC2
    db 0F3h,05Bh,0C3h
    dw step53
    db 000h
step53:
; RX_S_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check53
check53:
    db 0FEh,002h,0C2h
    dw fail_RX_S_HLU
    db 0F3h,05Bh,0C3h
    dw step54
    db 000h
step54:
; RX_L
    db 0DBh,0A8h,02Fh
    db 032h
    dw scratch
    db 000h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 011h,0A8h,012h,012h
    db 001h,001h,000h,000h
    db 040h,0C3h
    dw check54
check54:
    db 049h,0EDh,0C2h
    db 0F3h,05Bh,0C3h
    dw step55
    db 000h
step55:
; RX_L_CHECK
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 0DBh,0A8h,057h
    db 03Ah
    dw scratch
    db 002h
    db 0BAh
    db 040h,0C3h
    dw check55
check55:
    db 0C2h
    dw fail_RX_L_DATA
    db 0F3h,05Bh,0C3h
    dw step56
    db 000h
step56:
; RX_L_ALIAS
    db 03Ah
    dw scratch
    db 000h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check56
check56:
    db 0C2h
    dw fail_RX_L_ALIAS
    db 0F3h,05Bh,0C3h
    dw step57
    db 000h
step57:
; RX_L_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check57
check57:
    db 0FEh,000h,0C2h
    dw fail_RX_L_BC0
    db 0F3h,05Bh,0C3h
    dw step58
    db 000h
step58:
; RX_L_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check58
check58:
    db 0FEh,000h,0C2h
    dw fail_RX_L_BC1
    db 0F3h,05Bh,0C3h
    dw step59
    db 000h
step59:
; RX_L_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check59
check59:
    db 0FEh,000h,0C2h
    dw fail_RX_L_BC2
    db 0F3h,05Bh,0C3h
    dw step60
    db 000h
step60:
; RX_L_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check60
check60:
    db 0FEh,002h,0C2h
    dw fail_RX_L_HLU
    db 0F3h,05Bh,0C3h
    dw step61
    db 000h
step61:
; RX_S_COUNT
    db 03Eh,000h
    db 032h
    dw scratch
    db 000h
    db 021h
    dw scratch
    db 002h
    db 001h,001h,000h,001h
    db 011h,0A0h,012h,012h
    db 052h,0EDh,0C3h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 0EDh
    db 053h,026h,084h,002h
    db 040h,0C3h
    dw check61
check61:
    db 0C2h
    dw fail_RX_S_COUNT_Z
    db 0F5h,0E1h,07Dh,0E6h,002h
    db 0FEh,000h,0C2h
    dw fail_RX_S_COUNT_N
    db 0F3h,05Bh,0C3h
    dw step62
    db 000h
step62:
; RX_S_COUNT_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check62
check62:
    db 0FEh,000h,0C2h
    dw fail_RX_S_COUNT_BC0
    db 0F3h,05Bh,0C3h
    dw step63
    db 000h
step63:
; RX_S_COUNT_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check63
check63:
    db 0FEh,000h,0C2h
    dw fail_RX_S_COUNT_BC1
    db 0F3h,05Bh,0C3h
    dw step64
    db 000h
step64:
; RX_S_COUNT_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check64
check64:
    db 0FEh,001h,0C2h
    dw fail_RX_S_COUNT_BC2
    db 0F3h,05Bh,0C3h
    dw step65
    db 000h
step65:
; RX_S_COUNT_HLU
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check65
check65:
    db 0FEh,002h,0C2h
    dw fail_RX_S_COUNT_HLU
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_DATA:
    db 0FBh
    db 011h
    dw msg_LDI_S_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_ALIAS:
    db 0FBh
    db 011h
    dw msg_LDI_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_BC0:
    db 0FBh
    db 011h
    dw msg_LDI_S_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_BC1:
    db 0FBh
    db 011h
    dw msg_LDI_S_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_BC2:
    db 0FBh
    db 011h
    dw msg_LDI_S_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_HLU:
    db 0FBh
    db 011h
    dw msg_LDI_S_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_S_DEU:
    db 0FBh
    db 011h
    dw msg_LDI_S_DEU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_DATA:
    db 0FBh
    db 011h
    dw msg_LDI_L_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_ALIAS:
    db 0FBh
    db 011h
    dw msg_LDI_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_BC0:
    db 0FBh
    db 011h
    dw msg_LDI_L_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_BC1:
    db 0FBh
    db 011h
    dw msg_LDI_L_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_BC2:
    db 0FBh
    db 011h
    dw msg_LDI_L_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_HLU:
    db 0FBh
    db 011h
    dw msg_LDI_L_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_L_DEU:
    db 0FBh
    db 011h
    dw msg_LDI_L_DEU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_DATA:
    db 0FBh
    db 011h
    dw msg_LDIR_S_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_ALIAS:
    db 0FBh
    db 011h
    dw msg_LDIR_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_BC0:
    db 0FBh
    db 011h
    dw msg_LDIR_S_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_BC1:
    db 0FBh
    db 011h
    dw msg_LDIR_S_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_BC2:
    db 0FBh
    db 011h
    dw msg_LDIR_S_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_HLU:
    db 0FBh
    db 011h
    dw msg_LDIR_S_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_S_DEU:
    db 0FBh
    db 011h
    dw msg_LDIR_S_DEU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_DATA:
    db 0FBh
    db 011h
    dw msg_LDIR_L_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_ALIAS:
    db 0FBh
    db 011h
    dw msg_LDIR_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_BC0:
    db 0FBh
    db 011h
    dw msg_LDIR_L_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_BC1:
    db 0FBh
    db 011h
    dw msg_LDIR_L_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_BC2:
    db 0FBh
    db 011h
    dw msg_LDIR_L_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_HLU:
    db 0FBh
    db 011h
    dw msg_LDIR_L_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_L_DEU:
    db 0FBh
    db 011h
    dw msg_LDIR_L_DEU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_DATA:
    db 0FBh
    db 011h
    dw msg_INI_S_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_ALIAS:
    db 0FBh
    db 011h
    dw msg_INI_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_BC0:
    db 0FBh
    db 011h
    dw msg_INI_S_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_BC1:
    db 0FBh
    db 011h
    dw msg_INI_S_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_BC2:
    db 0FBh
    db 011h
    dw msg_INI_S_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_S_HLU:
    db 0FBh
    db 011h
    dw msg_INI_S_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_DATA:
    db 0FBh
    db 011h
    dw msg_INI_L_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_ALIAS:
    db 0FBh
    db 011h
    dw msg_INI_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_BC0:
    db 0FBh
    db 011h
    dw msg_INI_L_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_BC1:
    db 0FBh
    db 011h
    dw msg_INI_L_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_BC2:
    db 0FBh
    db 011h
    dw msg_INI_L_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_L_HLU:
    db 0FBh
    db 011h
    dw msg_INI_L_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_DATA:
    db 0FBh
    db 011h
    dw msg_RX_S_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_ALIAS:
    db 0FBh
    db 011h
    dw msg_RX_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_BC0:
    db 0FBh
    db 011h
    dw msg_RX_S_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_BC1:
    db 0FBh
    db 011h
    dw msg_RX_S_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_BC2:
    db 0FBh
    db 011h
    dw msg_RX_S_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_HLU:
    db 0FBh
    db 011h
    dw msg_RX_S_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_DATA:
    db 0FBh
    db 011h
    dw msg_RX_L_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_ALIAS:
    db 0FBh
    db 011h
    dw msg_RX_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_BC0:
    db 0FBh
    db 011h
    dw msg_RX_L_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_BC1:
    db 0FBh
    db 011h
    dw msg_RX_L_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_BC2:
    db 0FBh
    db 011h
    dw msg_RX_L_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_L_HLU:
    db 0FBh
    db 011h
    dw msg_RX_L_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_Z:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_N:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_N
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_BC0:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_BC1:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_BC2:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RX_S_COUNT_HLU:
    db 0FBh
    db 011h
    dw msg_RX_S_COUNT_HLU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,035h,057h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,035h,057h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_LDI_S_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_LDI_S_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_LDI_S_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_LDI_S_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_LDI_S_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_LDI_S_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_LDI_S_DEU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,053h,05Fh,044h,045h,055h,00Dh,00Ah,024h
msg_LDI_L_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_LDI_L_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_LDI_L_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_LDI_L_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_LDI_L_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_LDI_L_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_LDI_L_DEU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,04Ch,05Fh,044h,045h,055h,00Dh,00Ah,024h
msg_LDIR_S_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_LDIR_S_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_LDIR_S_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_LDIR_S_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_LDIR_S_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_LDIR_S_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_LDIR_S_DEU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,053h,05Fh,044h,045h,055h,00Dh,00Ah,024h
msg_LDIR_L_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_LDIR_L_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_LDIR_L_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_LDIR_L_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_LDIR_L_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_LDIR_L_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_LDIR_L_DEU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,04Ch,05Fh,044h,045h,055h,00Dh,00Ah,024h
msg_INI_S_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INI_S_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_INI_S_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INI_S_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INI_S_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INI_S_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,053h,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_INI_L_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INI_L_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_INI_L_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INI_L_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INI_L_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INI_L_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,04Ch,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_RX_S_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_RX_S_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_RX_S_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_RX_S_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_RX_S_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_RX_S_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_RX_L_DATA:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_RX_L_ALIAS:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_RX_L_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_RX_L_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_RX_L_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_RX_L_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,04Ch,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
msg_RX_S_COUNT_Z:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,05Ah,00Dh,00Ah,024h
msg_RX_S_COUNT_N:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,04Eh,00Dh,00Ah,024h
msg_RX_S_COUNT_BC0:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_RX_S_COUNT_BC1:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_RX_S_COUNT_BC2:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_RX_S_COUNT_HLU:
    db 041h,044h,04Ch,032h,035h,057h,020h,046h,041h,049h,04Ch,020h,052h,058h,05Fh,053h,05Fh,043h,04Fh,055h,04Eh,054h,05Fh,048h,04Ch,055h,00Dh,00Ah,024h
scratch:
    db 000h
    db 000h
