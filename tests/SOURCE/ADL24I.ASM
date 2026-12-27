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
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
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
    db 0EDh,0A2h
    db 03Ah
    dw scratch
    db 002h
    db 0BAh
    db 040h,0C3h
    dw check1
check1:
    db 0C2h
    dw fail_PREFLIGHT_MEM
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; PREFLIGHT_ALIAS
    db 03Ah
    dw scratch
    db 000h
    db 02Fh,0BAh
    db 040h,0C3h
    dw check2
check2:
    db 0C2h
    dw fail_PREFLIGHT_ALIAS
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; INI
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,0A8h,001h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0A2h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check3
check3:
    db 0C2h
    dw fail_INI_DATA
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; INI_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,000h,0C2h
    dw fail_INI_HL0
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; INI_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,000h,0C2h
    dw fail_INI_HL1
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; INI_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,002h,0C2h
    dw fail_INI_HL2
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; INI_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,0A8h,0C2h
    dw fail_INI_BC0
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; INI_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,000h,0C2h
    dw fail_INI_BC1
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; INI_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,012h,0C2h
    dw fail_INI_BC2
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; IND
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 001h,0A8h,001h,012h
    db 021h,000h,000h,002h
    db 0EDh,0AAh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check10
check10:
    db 0C2h
    dw fail_IND_DATA
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; IND_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,0FFh,0C2h
    dw fail_IND_HL0
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; IND_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,0FFh,0C2h
    dw fail_IND_HL1
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; IND_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,001h,0C2h
    dw fail_IND_HL2
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IND_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,0A8h,0C2h
    dw fail_IND_BC0
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; IND_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,000h,0C2h
    dw fail_IND_BC1
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IND_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,012h,0C2h
    dw fail_IND_BC2
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; INIR
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 001h,0A8h,002h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0B2h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check17
check17:
    db 0C2h
    dw fail_INIR_DATA
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; INIR_DATA2
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check18
check18:
    db 0C2h
    dw fail_INIR_DATA2
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; INIR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,001h,0C2h
    dw fail_INIR_HL0
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; INIR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,000h,0C2h
    dw fail_INIR_HL1
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; INIR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,002h,0C2h
    dw fail_INIR_HL2
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; INIR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,0A8h,0C2h
    dw fail_INIR_BC0
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; INIR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,000h,0C2h
    dw fail_INIR_BC1
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; INIR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,012h,0C2h
    dw fail_INIR_BC2
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; INDR
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,0A8h,002h,012h
    db 021h,000h,000h,002h
    db 0EDh,0BAh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check25
check25:
    db 0C2h
    dw fail_INDR_DATA
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; INDR_DATA2
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check26
check26:
    db 0C2h
    dw fail_INDR_DATA2
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; INDR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,0FEh,0C2h
    dw fail_INDR_HL0
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; INDR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,0FFh,0C2h
    dw fail_INDR_HL1
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; INDR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,001h,0C2h
    dw fail_INDR_HL2
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; INDR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,0A8h,0C2h
    dw fail_INDR_BC0
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; INDR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,000h,0C2h
    dw fail_INDR_BC1
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; INDR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,012h,0C2h
    dw fail_INDR_BC2
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; INIM
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,0A8h,001h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,082h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check33
check33:
    db 0C2h
    dw fail_INIM_DATA
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; INIM_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,000h,0C2h
    dw fail_INIM_HL0
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; INIM_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check35
check35:
    db 0FEh,000h,0C2h
    dw fail_INIM_HL1
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; INIM_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,002h,0C2h
    dw fail_INIM_HL2
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; INIM_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,0A9h,0C2h
    dw fail_INIM_BC0
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; INIM_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,000h,0C2h
    dw fail_INIM_BC1
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; INIM_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check39
check39:
    db 0FEh,012h,0C2h
    dw fail_INIM_BC2
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; INDM
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 001h,0A8h,001h,012h
    db 021h,000h,000h,002h
    db 0EDh,08Ah
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,000h,000h,002h
    db 0BAh
    db 040h,0C3h
    dw check40
check40:
    db 0C2h
    dw fail_INDM_DATA
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; INDM_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check41
check41:
    db 0FEh,0FFh,0C2h
    dw fail_INDM_HL0
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; INDM_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check42
check42:
    db 0FEh,0FFh,0C2h
    dw fail_INDM_HL1
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; INDM_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check43
check43:
    db 0FEh,001h,0C2h
    dw fail_INDM_HL2
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; INDM_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check44
check44:
    db 0FEh,0A7h,0C2h
    dw fail_INDM_BC0
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; INDM_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check45
check45:
    db 0FEh,000h,0C2h
    dw fail_INDM_BC1
    db 0F3h,05Bh,0C3h
    dw step46
    db 000h
step46:
; INDM_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check46
check46:
    db 0FEh,012h,0C2h
    dw fail_INDM_BC2
    db 0F3h,05Bh,0C3h
    dw step47
    db 000h
step47:
; INIMR
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 001h,0A8h,002h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,092h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check47
check47:
    db 0C2h
    dw fail_INIMR_DATA
    db 0F3h,05Bh,0C3h
    dw step48
    db 000h
step48:
; INIMR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check48
check48:
    db 0FEh,001h,0C2h
    dw fail_INIMR_HL0
    db 0F3h,05Bh,0C3h
    dw step49
    db 000h
step49:
; INIMR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check49
check49:
    db 0FEh,000h,0C2h
    dw fail_INIMR_HL1
    db 0F3h,05Bh,0C3h
    dw step50
    db 000h
step50:
; INIMR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check50
check50:
    db 0FEh,002h,0C2h
    dw fail_INIMR_HL2
    db 0F3h,05Bh,0C3h
    dw step51
    db 000h
step51:
; INIMR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check51
check51:
    db 0FEh,0AAh,0C2h
    dw fail_INIMR_BC0
    db 0F3h,05Bh,0C3h
    dw step52
    db 000h
step52:
; INIMR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check52
check52:
    db 0FEh,000h,0C2h
    dw fail_INIMR_BC1
    db 0F3h,05Bh,0C3h
    dw step53
    db 000h
step53:
; INIMR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check53
check53:
    db 0FEh,012h,0C2h
    dw fail_INIMR_BC2
    db 0F3h,05Bh,0C3h
    dw step54
    db 000h
step54:
; INDMR
    db 0DBh,0A8h,057h
    db 07Ah,02Fh
    db 032h,000h,000h,002h
    db 07Ah,02Fh
    db 032h,0FFh,0FFh,001h
    db 001h,0A9h,002h,012h
    db 021h,000h,000h,002h
    db 0EDh,09Ah
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 03Ah,0FFh,0FFh,001h
    db 0BAh
    db 040h,0C3h
    dw check54
check54:
    db 0C2h
    dw fail_INDMR_DATA
    db 0F3h,05Bh,0C3h
    dw step55
    db 000h
step55:
; INDMR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check55
check55:
    db 0FEh,0FEh,0C2h
    dw fail_INDMR_HL0
    db 0F3h,05Bh,0C3h
    dw step56
    db 000h
step56:
; INDMR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check56
check56:
    db 0FEh,0FFh,0C2h
    dw fail_INDMR_HL1
    db 0F3h,05Bh,0C3h
    dw step57
    db 000h
step57:
; INDMR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check57
check57:
    db 0FEh,001h,0C2h
    dw fail_INDMR_HL2
    db 0F3h,05Bh,0C3h
    dw step58
    db 000h
step58:
; INDMR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check58
check58:
    db 0FEh,0A7h,0C2h
    dw fail_INDMR_BC0
    db 0F3h,05Bh,0C3h
    dw step59
    db 000h
step59:
; INDMR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check59
check59:
    db 0FEh,000h,0C2h
    dw fail_INDMR_BC1
    db 0F3h,05Bh,0C3h
    dw step60
    db 000h
step60:
; INDMR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check60
check60:
    db 0FEh,012h,0C2h
    dw fail_INDMR_BC2
    db 0F3h,05Bh,0C3h
    dw step61
    db 000h
step61:
; OUTI
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,0A0h,001h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0A3h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check61
check61:
    db 0F3h,05Bh,0C3h
    dw step62
    db 000h
step62:
; OUTI_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check62
check62:
    db 0FEh,000h,0C2h
    dw fail_OUTI_HL0
    db 0F3h,05Bh,0C3h
    dw step63
    db 000h
step63:
; OUTI_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check63
check63:
    db 0FEh,000h,0C2h
    dw fail_OUTI_HL1
    db 0F3h,05Bh,0C3h
    dw step64
    db 000h
step64:
; OUTI_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check64
check64:
    db 0FEh,002h,0C2h
    dw fail_OUTI_HL2
    db 0F3h,05Bh,0C3h
    dw step65
    db 000h
step65:
; OUTI_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check65
check65:
    db 0FEh,0A0h,0C2h
    dw fail_OUTI_BC0
    db 0F3h,05Bh,0C3h
    dw step66
    db 000h
step66:
; OUTI_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check66
check66:
    db 0FEh,000h,0C2h
    dw fail_OUTI_BC1
    db 0F3h,05Bh,0C3h
    dw step67
    db 000h
step67:
; OUTI_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check67
check67:
    db 0FEh,012h,0C2h
    dw fail_OUTI_BC2
    db 0F3h,05Bh,0C3h
    dw step68
    db 000h
step68:
; OUTD
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 001h,0A0h,001h,012h
    db 021h,000h,000h,002h
    db 0EDh,0ABh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check68
check68:
    db 0F3h,05Bh,0C3h
    dw step69
    db 000h
step69:
; OUTD_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check69
check69:
    db 0FEh,0FFh,0C2h
    dw fail_OUTD_HL0
    db 0F3h,05Bh,0C3h
    dw step70
    db 000h
step70:
; OUTD_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check70
check70:
    db 0FEh,0FFh,0C2h
    dw fail_OUTD_HL1
    db 0F3h,05Bh,0C3h
    dw step71
    db 000h
step71:
; OUTD_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check71
check71:
    db 0FEh,001h,0C2h
    dw fail_OUTD_HL2
    db 0F3h,05Bh,0C3h
    dw step72
    db 000h
step72:
; OUTD_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check72
check72:
    db 0FEh,0A0h,0C2h
    dw fail_OUTD_BC0
    db 0F3h,05Bh,0C3h
    dw step73
    db 000h
step73:
; OUTD_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check73
check73:
    db 0FEh,000h,0C2h
    dw fail_OUTD_BC1
    db 0F3h,05Bh,0C3h
    dw step74
    db 000h
step74:
; OUTD_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check74
check74:
    db 0FEh,012h,0C2h
    dw fail_OUTD_BC2
    db 0F3h,05Bh,0C3h
    dw step75
    db 000h
step75:
; OTIR
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 001h,0A0h,002h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,0B3h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check75
check75:
    db 0F3h,05Bh,0C3h
    dw step76
    db 000h
step76:
; OTIR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check76
check76:
    db 0FEh,001h,0C2h
    dw fail_OTIR_HL0
    db 0F3h,05Bh,0C3h
    dw step77
    db 000h
step77:
; OTIR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check77
check77:
    db 0FEh,000h,0C2h
    dw fail_OTIR_HL1
    db 0F3h,05Bh,0C3h
    dw step78
    db 000h
step78:
; OTIR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check78
check78:
    db 0FEh,002h,0C2h
    dw fail_OTIR_HL2
    db 0F3h,05Bh,0C3h
    dw step79
    db 000h
step79:
; OTIR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check79
check79:
    db 0FEh,0A0h,0C2h
    dw fail_OTIR_BC0
    db 0F3h,05Bh,0C3h
    dw step80
    db 000h
step80:
; OTIR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check80
check80:
    db 0FEh,000h,0C2h
    dw fail_OTIR_BC1
    db 0F3h,05Bh,0C3h
    dw step81
    db 000h
step81:
; OTIR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check81
check81:
    db 0FEh,012h,0C2h
    dw fail_OTIR_BC2
    db 0F3h,05Bh,0C3h
    dw step82
    db 000h
step82:
; OTDR
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,0A0h,002h,012h
    db 021h,000h,000h,002h
    db 0EDh,0BBh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check82
check82:
    db 0F3h,05Bh,0C3h
    dw step83
    db 000h
step83:
; OTDR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check83
check83:
    db 0FEh,0FEh,0C2h
    dw fail_OTDR_HL0
    db 0F3h,05Bh,0C3h
    dw step84
    db 000h
step84:
; OTDR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check84
check84:
    db 0FEh,0FFh,0C2h
    dw fail_OTDR_HL1
    db 0F3h,05Bh,0C3h
    dw step85
    db 000h
step85:
; OTDR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check85
check85:
    db 0FEh,001h,0C2h
    dw fail_OTDR_HL2
    db 0F3h,05Bh,0C3h
    dw step86
    db 000h
step86:
; OTDR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check86
check86:
    db 0FEh,0A0h,0C2h
    dw fail_OTDR_BC0
    db 0F3h,05Bh,0C3h
    dw step87
    db 000h
step87:
; OTDR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check87
check87:
    db 0FEh,000h,0C2h
    dw fail_OTDR_BC1
    db 0F3h,05Bh,0C3h
    dw step88
    db 000h
step88:
; OTDR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check88
check88:
    db 0FEh,012h,0C2h
    dw fail_OTDR_BC2
    db 0F3h,05Bh,0C3h
    dw step89
    db 000h
step89:
; OTIM
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,0A0h,001h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,083h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check89
check89:
    db 0F3h,05Bh,0C3h
    dw step90
    db 000h
step90:
; OTIM_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check90
check90:
    db 0FEh,000h,0C2h
    dw fail_OTIM_HL0
    db 0F3h,05Bh,0C3h
    dw step91
    db 000h
step91:
; OTIM_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check91
check91:
    db 0FEh,000h,0C2h
    dw fail_OTIM_HL1
    db 0F3h,05Bh,0C3h
    dw step92
    db 000h
step92:
; OTIM_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check92
check92:
    db 0FEh,002h,0C2h
    dw fail_OTIM_HL2
    db 0F3h,05Bh,0C3h
    dw step93
    db 000h
step93:
; OTIM_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check93
check93:
    db 0FEh,0A1h,0C2h
    dw fail_OTIM_BC0
    db 0F3h,05Bh,0C3h
    dw step94
    db 000h
step94:
; OTIM_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check94
check94:
    db 0FEh,000h,0C2h
    dw fail_OTIM_BC1
    db 0F3h,05Bh,0C3h
    dw step95
    db 000h
step95:
; OTIM_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check95
check95:
    db 0FEh,012h,0C2h
    dw fail_OTIM_BC2
    db 0F3h,05Bh,0C3h
    dw step96
    db 000h
step96:
; OTDM
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 001h,0A0h,001h,012h
    db 021h,000h,000h,002h
    db 0EDh,08Bh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check96
check96:
    db 0F3h,05Bh,0C3h
    dw step97
    db 000h
step97:
; OTDM_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check97
check97:
    db 0FEh,0FFh,0C2h
    dw fail_OTDM_HL0
    db 0F3h,05Bh,0C3h
    dw step98
    db 000h
step98:
; OTDM_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check98
check98:
    db 0FEh,0FFh,0C2h
    dw fail_OTDM_HL1
    db 0F3h,05Bh,0C3h
    dw step99
    db 000h
step99:
; OTDM_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check99
check99:
    db 0FEh,001h,0C2h
    dw fail_OTDM_HL2
    db 0F3h,05Bh,0C3h
    dw step100
    db 000h
step100:
; OTDM_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check100
check100:
    db 0FEh,09Fh,0C2h
    dw fail_OTDM_BC0
    db 0F3h,05Bh,0C3h
    dw step101
    db 000h
step101:
; OTDM_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check101
check101:
    db 0FEh,000h,0C2h
    dw fail_OTDM_BC1
    db 0F3h,05Bh,0C3h
    dw step102
    db 000h
step102:
; OTDM_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check102
check102:
    db 0FEh,012h,0C2h
    dw fail_OTDM_BC2
    db 0F3h,05Bh,0C3h
    dw step103
    db 000h
step103:
; OTIMR
    db 03Eh,000h
    db 032h,0FFh,0FFh,001h
    db 001h,0A0h,001h,012h
    db 021h,0FFh,0FFh,001h
    db 0EDh,093h
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check103
check103:
    db 0F3h,05Bh,0C3h
    dw step104
    db 000h
step104:
; OTIMR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check104
check104:
    db 0FEh,000h,0C2h
    dw fail_OTIMR_HL0
    db 0F3h,05Bh,0C3h
    dw step105
    db 000h
step105:
; OTIMR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check105
check105:
    db 0FEh,000h,0C2h
    dw fail_OTIMR_HL1
    db 0F3h,05Bh,0C3h
    dw step106
    db 000h
step106:
; OTIMR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check106
check106:
    db 0FEh,002h,0C2h
    dw fail_OTIMR_HL2
    db 0F3h,05Bh,0C3h
    dw step107
    db 000h
step107:
; OTIMR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check107
check107:
    db 0FEh,0A1h,0C2h
    dw fail_OTIMR_BC0
    db 0F3h,05Bh,0C3h
    dw step108
    db 000h
step108:
; OTIMR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check108
check108:
    db 0FEh,000h,0C2h
    dw fail_OTIMR_BC1
    db 0F3h,05Bh,0C3h
    dw step109
    db 000h
step109:
; OTIMR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check109
check109:
    db 0FEh,012h,0C2h
    dw fail_OTIMR_BC2
    db 0F3h,05Bh,0C3h
    dw step110
    db 000h
step110:
; OTDMR
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 001h,0A0h,001h,012h
    db 021h,000h,000h,002h
    db 0EDh,09Bh
    db 022h,020h,084h,002h
    db 0EDh
    db 043h,023h,084h,002h
    db 040h,0C3h
    dw check110
check110:
    db 0F3h,05Bh,0C3h
    dw step111
    db 000h
step111:
; OTDMR_HL0
    db 03Ah,020h,084h,002h
    db 040h,0C3h
    dw check111
check111:
    db 0FEh,0FFh,0C2h
    dw fail_OTDMR_HL0
    db 0F3h,05Bh,0C3h
    dw step112
    db 000h
step112:
; OTDMR_HL1
    db 03Ah,021h,084h,002h
    db 040h,0C3h
    dw check112
check112:
    db 0FEh,0FFh,0C2h
    dw fail_OTDMR_HL1
    db 0F3h,05Bh,0C3h
    dw step113
    db 000h
step113:
; OTDMR_HL2
    db 03Ah,022h,084h,002h
    db 040h,0C3h
    dw check113
check113:
    db 0FEh,001h,0C2h
    dw fail_OTDMR_HL2
    db 0F3h,05Bh,0C3h
    dw step114
    db 000h
step114:
; OTDMR_BC0
    db 03Ah,023h,084h,002h
    db 040h,0C3h
    dw check114
check114:
    db 0FEh,09Fh,0C2h
    dw fail_OTDMR_BC0
    db 0F3h,05Bh,0C3h
    dw step115
    db 000h
step115:
; OTDMR_BC1
    db 03Ah,024h,084h,002h
    db 040h,0C3h
    dw check115
check115:
    db 0FEh,000h,0C2h
    dw fail_OTDMR_BC1
    db 0F3h,05Bh,0C3h
    dw step116
    db 000h
step116:
; OTDMR_BC2
    db 03Ah,025h,084h,002h
    db 040h,0C3h
    dw check116
check116:
    db 0FEh,012h,0C2h
    dw fail_OTDMR_BC2
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PREFLIGHT_MEM:
    db 0FBh
    db 011h
    dw msg_PREFLIGHT_MEM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PREFLIGHT_ALIAS:
    db 0FBh
    db 011h
    dw msg_PREFLIGHT_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_DATA:
    db 0FBh
    db 011h
    dw msg_INI_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_HL0:
    db 0FBh
    db 011h
    dw msg_INI_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_HL1:
    db 0FBh
    db 011h
    dw msg_INI_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_HL2:
    db 0FBh
    db 011h
    dw msg_INI_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_BC0:
    db 0FBh
    db 011h
    dw msg_INI_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_BC1:
    db 0FBh
    db 011h
    dw msg_INI_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INI_BC2:
    db 0FBh
    db 011h
    dw msg_INI_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_DATA:
    db 0FBh
    db 011h
    dw msg_IND_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_HL0:
    db 0FBh
    db 011h
    dw msg_IND_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_HL1:
    db 0FBh
    db 011h
    dw msg_IND_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_HL2:
    db 0FBh
    db 011h
    dw msg_IND_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_BC0:
    db 0FBh
    db 011h
    dw msg_IND_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_BC1:
    db 0FBh
    db 011h
    dw msg_IND_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IND_BC2:
    db 0FBh
    db 011h
    dw msg_IND_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_DATA:
    db 0FBh
    db 011h
    dw msg_INIR_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_DATA2:
    db 0FBh
    db 011h
    dw msg_INIR_DATA2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_HL0:
    db 0FBh
    db 011h
    dw msg_INIR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_HL1:
    db 0FBh
    db 011h
    dw msg_INIR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_HL2:
    db 0FBh
    db 011h
    dw msg_INIR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_BC0:
    db 0FBh
    db 011h
    dw msg_INIR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_BC1:
    db 0FBh
    db 011h
    dw msg_INIR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIR_BC2:
    db 0FBh
    db 011h
    dw msg_INIR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_DATA:
    db 0FBh
    db 011h
    dw msg_INDR_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_DATA2:
    db 0FBh
    db 011h
    dw msg_INDR_DATA2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_HL0:
    db 0FBh
    db 011h
    dw msg_INDR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_HL1:
    db 0FBh
    db 011h
    dw msg_INDR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_HL2:
    db 0FBh
    db 011h
    dw msg_INDR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_BC0:
    db 0FBh
    db 011h
    dw msg_INDR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_BC1:
    db 0FBh
    db 011h
    dw msg_INDR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDR_BC2:
    db 0FBh
    db 011h
    dw msg_INDR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_DATA:
    db 0FBh
    db 011h
    dw msg_INIM_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_HL0:
    db 0FBh
    db 011h
    dw msg_INIM_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_HL1:
    db 0FBh
    db 011h
    dw msg_INIM_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_HL2:
    db 0FBh
    db 011h
    dw msg_INIM_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_BC0:
    db 0FBh
    db 011h
    dw msg_INIM_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_BC1:
    db 0FBh
    db 011h
    dw msg_INIM_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIM_BC2:
    db 0FBh
    db 011h
    dw msg_INIM_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_DATA:
    db 0FBh
    db 011h
    dw msg_INDM_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_HL0:
    db 0FBh
    db 011h
    dw msg_INDM_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_HL1:
    db 0FBh
    db 011h
    dw msg_INDM_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_HL2:
    db 0FBh
    db 011h
    dw msg_INDM_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_BC0:
    db 0FBh
    db 011h
    dw msg_INDM_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_BC1:
    db 0FBh
    db 011h
    dw msg_INDM_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDM_BC2:
    db 0FBh
    db 011h
    dw msg_INDM_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_DATA:
    db 0FBh
    db 011h
    dw msg_INIMR_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_HL0:
    db 0FBh
    db 011h
    dw msg_INIMR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_HL1:
    db 0FBh
    db 011h
    dw msg_INIMR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_HL2:
    db 0FBh
    db 011h
    dw msg_INIMR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_BC0:
    db 0FBh
    db 011h
    dw msg_INIMR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_BC1:
    db 0FBh
    db 011h
    dw msg_INIMR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INIMR_BC2:
    db 0FBh
    db 011h
    dw msg_INIMR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_DATA:
    db 0FBh
    db 011h
    dw msg_INDMR_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_HL0:
    db 0FBh
    db 011h
    dw msg_INDMR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_HL1:
    db 0FBh
    db 011h
    dw msg_INDMR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_HL2:
    db 0FBh
    db 011h
    dw msg_INDMR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_BC0:
    db 0FBh
    db 011h
    dw msg_INDMR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_BC1:
    db 0FBh
    db 011h
    dw msg_INDMR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_INDMR_BC2:
    db 0FBh
    db 011h
    dw msg_INDMR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_HL0:
    db 0FBh
    db 011h
    dw msg_OUTI_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_HL1:
    db 0FBh
    db 011h
    dw msg_OUTI_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_HL2:
    db 0FBh
    db 011h
    dw msg_OUTI_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_BC0:
    db 0FBh
    db 011h
    dw msg_OUTI_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_BC1:
    db 0FBh
    db 011h
    dw msg_OUTI_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTI_BC2:
    db 0FBh
    db 011h
    dw msg_OUTI_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_HL0:
    db 0FBh
    db 011h
    dw msg_OUTD_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_HL1:
    db 0FBh
    db 011h
    dw msg_OUTD_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_HL2:
    db 0FBh
    db 011h
    dw msg_OUTD_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_BC0:
    db 0FBh
    db 011h
    dw msg_OUTD_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_BC1:
    db 0FBh
    db 011h
    dw msg_OUTD_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OUTD_BC2:
    db 0FBh
    db 011h
    dw msg_OUTD_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_HL0:
    db 0FBh
    db 011h
    dw msg_OTIR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_HL1:
    db 0FBh
    db 011h
    dw msg_OTIR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_HL2:
    db 0FBh
    db 011h
    dw msg_OTIR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_BC0:
    db 0FBh
    db 011h
    dw msg_OTIR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_BC1:
    db 0FBh
    db 011h
    dw msg_OTIR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIR_BC2:
    db 0FBh
    db 011h
    dw msg_OTIR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_HL0:
    db 0FBh
    db 011h
    dw msg_OTDR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_HL1:
    db 0FBh
    db 011h
    dw msg_OTDR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_HL2:
    db 0FBh
    db 011h
    dw msg_OTDR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_BC0:
    db 0FBh
    db 011h
    dw msg_OTDR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_BC1:
    db 0FBh
    db 011h
    dw msg_OTDR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDR_BC2:
    db 0FBh
    db 011h
    dw msg_OTDR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_HL0:
    db 0FBh
    db 011h
    dw msg_OTIM_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_HL1:
    db 0FBh
    db 011h
    dw msg_OTIM_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_HL2:
    db 0FBh
    db 011h
    dw msg_OTIM_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_BC0:
    db 0FBh
    db 011h
    dw msg_OTIM_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_BC1:
    db 0FBh
    db 011h
    dw msg_OTIM_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIM_BC2:
    db 0FBh
    db 011h
    dw msg_OTIM_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_HL0:
    db 0FBh
    db 011h
    dw msg_OTDM_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_HL1:
    db 0FBh
    db 011h
    dw msg_OTDM_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_HL2:
    db 0FBh
    db 011h
    dw msg_OTDM_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_BC0:
    db 0FBh
    db 011h
    dw msg_OTDM_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_BC1:
    db 0FBh
    db 011h
    dw msg_OTDM_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDM_BC2:
    db 0FBh
    db 011h
    dw msg_OTDM_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_HL0:
    db 0FBh
    db 011h
    dw msg_OTIMR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_HL1:
    db 0FBh
    db 011h
    dw msg_OTIMR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_HL2:
    db 0FBh
    db 011h
    dw msg_OTIMR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_BC0:
    db 0FBh
    db 011h
    dw msg_OTIMR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_BC1:
    db 0FBh
    db 011h
    dw msg_OTIMR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTIMR_BC2:
    db 0FBh
    db 011h
    dw msg_OTIMR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_HL0:
    db 0FBh
    db 011h
    dw msg_OTDMR_HL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_HL1:
    db 0FBh
    db 011h
    dw msg_OTDMR_HL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_HL2:
    db 0FBh
    db 011h
    dw msg_OTDMR_HL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_BC0:
    db 0FBh
    db 011h
    dw msg_OTDMR_BC0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_BC1:
    db 0FBh
    db 011h
    dw msg_OTDMR_BC1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_OTDMR_BC2:
    db 0FBh
    db 011h
    dw msg_OTDMR_BC2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,034h,049h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,034h,049h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_PREFLIGHT_MEM:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,050h,052h,045h,046h,04Ch,049h,047h,048h,054h,05Fh,04Dh,045h,04Dh,00Dh,00Ah,024h
msg_PREFLIGHT_ALIAS:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,050h,052h,045h,046h,04Ch,049h,047h,048h,054h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_INI_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INI_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INI_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INI_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INI_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INI_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INI_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_IND_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_IND_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_IND_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_IND_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_IND_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_IND_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_IND_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INIR_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INIR_DATA2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,044h,041h,054h,041h,032h,00Dh,00Ah,024h
msg_INIR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INIR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INIR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INIR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INIR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INIR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INDR_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INDR_DATA2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,044h,041h,054h,041h,032h,00Dh,00Ah,024h
msg_INDR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INDR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INDR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INDR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INDR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INDR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INIM_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INIM_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INIM_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INIM_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INIM_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INIM_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INIM_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INDM_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INDM_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INDM_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INDM_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INDM_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INDM_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INDM_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INIMR_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INIMR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INIMR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INIMR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INIMR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INIMR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INIMR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,049h,04Dh,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_INDMR_DATA:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
msg_INDMR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_INDMR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_INDMR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_INDMR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_INDMR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_INDMR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Eh,044h,04Dh,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OUTI_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OUTI_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OUTI_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OUTI_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OUTI_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OUTI_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,049h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OUTD_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OUTD_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OUTD_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OUTD_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OUTD_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OUTD_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,055h,054h,044h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTIR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTIR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTIR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTIR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTIR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTIR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTDR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTDR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTDR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTDR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTDR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTDR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTIM_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTIM_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTIM_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTIM_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTIM_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTIM_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTDM_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTDM_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTDM_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTDM_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTDM_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTDM_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTIMR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTIMR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTIMR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTIMR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTIMR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTIMR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,049h,04Dh,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
msg_OTDMR_HL0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,048h,04Ch,030h,00Dh,00Ah,024h
msg_OTDMR_HL1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,048h,04Ch,031h,00Dh,00Ah,024h
msg_OTDMR_HL2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,048h,04Ch,032h,00Dh,00Ah,024h
msg_OTDMR_BC0:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,042h,043h,030h,00Dh,00Ah,024h
msg_OTDMR_BC1:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,042h,043h,031h,00Dh,00Ah,024h
msg_OTDMR_BC2:
    db 041h,044h,04Ch,032h,034h,049h,020h,046h,041h,049h,04Ch,020h,04Fh,054h,044h,04Dh,052h,05Fh,042h,043h,032h,00Dh,00Ah,024h
scratch:
    db 000h
