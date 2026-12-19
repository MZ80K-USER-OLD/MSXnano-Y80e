org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; HL_BC_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 021h,0FFh,0FFh,001h
    db 001h,080h,091h,002h
    db 0EDh,00Fh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,080h,0C2h
    dw fail_HL_BC_ST0
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; HL_BC_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,091h,0C2h
    dw fail_HL_BC_ST1
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; HL_BC_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,002h,0C2h
    dw fail_HL_BC_ST2
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; HL_BC_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,098h,0C2h
    dw fail_HL_BC_POST
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; HL_BC_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 021h,0FFh,0FFh,001h
    db 0EDh,007h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,063h,0C2h
    dw fail_HL_BC_LD
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; HL_DE_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 021h,0FFh,0FFh,001h
    db 011h,080h,091h,002h
    db 0EDh,01Fh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,080h,0C2h
    dw fail_HL_DE_ST0
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; HL_DE_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,091h,0C2h
    dw fail_HL_DE_ST1
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; HL_DE_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,002h,0C2h
    dw fail_HL_DE_ST2
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; HL_DE_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,098h,0C2h
    dw fail_HL_DE_POST
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; HL_DE_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 011h,000h,090h,001h
    db 021h,0FFh,0FFh,001h
    db 0EDh,017h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,063h,0C2h
    dw fail_HL_DE_LD
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; HL_HL_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 021h,0FFh,0FFh,001h
    db 0EDh,02Fh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,0FFh,0C2h
    dw fail_HL_HL_ST0
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; HL_HL_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,0FFh,0C2h
    dw fail_HL_HL_ST1
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; HL_HL_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,001h,0C2h
    dw fail_HL_HL_ST2
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; HL_HL_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,098h,0C2h
    dw fail_HL_HL_POST
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; HL_HL_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 021h,0FFh,0FFh,001h
    db 0EDh,027h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,063h,0C2h
    dw fail_HL_HL_LD
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IX_BC_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0DDh,021h,000h,000h,002h
    db 001h,080h,091h,002h
    db 0DDh,00Fh,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,080h,0C2h
    dw fail_IX_BC_ST0
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; IX_BC_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,091h,0C2h
    dw fail_IX_BC_ST1
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; IX_BC_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,002h,0C2h
    dw fail_IX_BC_ST2
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IX_BC_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,098h,0C2h
    dw fail_IX_BC_POST
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_BC_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0DDh,021h,000h,000h,002h
    db 0DDh,007h,0FFh
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,063h,0C2h
    dw fail_IX_BC_LD
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IX_DE_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0DDh,021h,000h,000h,002h
    db 011h,080h,091h,002h
    db 0DDh,01Fh,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,080h,0C2h
    dw fail_IX_DE_ST0
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IX_DE_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,091h,0C2h
    dw fail_IX_DE_ST1
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IX_DE_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,002h,0C2h
    dw fail_IX_DE_ST2
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IX_DE_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,098h,0C2h
    dw fail_IX_DE_POST
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; IX_DE_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 011h,000h,090h,001h
    db 0DDh,021h,000h,000h,002h
    db 0DDh,017h,0FFh
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,063h,0C2h
    dw fail_IX_DE_LD
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; IX_HL_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0DDh,021h,000h,000h,002h
    db 021h,080h,091h,002h
    db 0DDh,02Fh,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,080h,0C2h
    dw fail_IX_HL_ST0
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; IX_HL_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,091h,0C2h
    dw fail_IX_HL_ST1
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; IX_HL_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,002h,0C2h
    dw fail_IX_HL_ST2
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; IX_HL_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,098h,0C2h
    dw fail_IX_HL_POST
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; IX_HL_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 021h,000h,090h,001h
    db 0DDh,021h,000h,000h,002h
    db 0DDh,027h,0FFh
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,063h,0C2h
    dw fail_IX_HL_LD
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; IY_BC_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0FDh,021h,0FEh,0FFh,001h
    db 001h,080h,091h,002h
    db 0FDh,00Fh,001h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,080h,0C2h
    dw fail_IY_BC_ST0
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; IY_BC_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,091h,0C2h
    dw fail_IY_BC_ST1
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; IY_BC_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check33
check33:
    db 0FEh,002h,0C2h
    dw fail_IY_BC_ST2
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; IY_BC_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,098h,0C2h
    dw fail_IY_BC_POST
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; IY_BC_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0FDh,021h,0FEh,0FFh,001h
    db 0FDh,007h,001h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check35
check35:
    db 0FEh,063h,0C2h
    dw fail_IY_BC_LD
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; IY_DE_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0FDh,021h,0FEh,0FFh,001h
    db 011h,080h,091h,002h
    db 0FDh,01Fh,001h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,080h,0C2h
    dw fail_IY_DE_ST0
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; IY_DE_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,091h,0C2h
    dw fail_IY_DE_ST1
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; IY_DE_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,002h,0C2h
    dw fail_IY_DE_ST2
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; IY_DE_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check39
check39:
    db 0FEh,098h,0C2h
    dw fail_IY_DE_POST
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; IY_DE_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 011h,000h,090h,001h
    db 0FDh,021h,0FEh,0FFh,001h
    db 0FDh,017h,001h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check40
check40:
    db 0FEh,063h,0C2h
    dw fail_IY_DE_LD
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; IY_HL_ST
    db 03Eh,098h
    db 032h,0FEh,0FFh,001h
    db 03Eh,098h
    db 032h,0FFh,0FFh,001h
    db 03Eh,098h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,001h,000h,002h
    db 03Eh,098h
    db 032h,002h,000h,002h
    db 0FDh,021h,0FEh,0FFh,001h
    db 021h,080h,091h,002h
    db 0FDh,02Fh,001h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check41
check41:
    db 0FEh,080h,0C2h
    dw fail_IY_HL_ST0
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; IY_HL_ST1
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check42
check42:
    db 0FEh,091h,0C2h
    dw fail_IY_HL_ST1
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; IY_HL_ST2
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check43
check43:
    db 0FEh,002h,0C2h
    dw fail_IY_HL_ST2
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; IY_HL_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check44
check44:
    db 0FEh,098h,0C2h
    dw fail_IY_HL_POST
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; IY_HL_LD
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,063h
    db 032h,080h,091h,002h
    db 021h,000h,090h,001h
    db 0FDh,021h,0FEh,0FFh,001h
    db 0FDh,027h,001h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check45
check45:
    db 0FEh,063h,0C2h
    dw fail_IY_HL_LD
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BC_ST0:
    db 0FBh
    db 011h
    dw msg_HL_BC_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BC_ST1:
    db 0FBh
    db 011h
    dw msg_HL_BC_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BC_ST2:
    db 0FBh
    db 011h
    dw msg_HL_BC_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BC_POST:
    db 0FBh
    db 011h
    dw msg_HL_BC_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BC_LD:
    db 0FBh
    db 011h
    dw msg_HL_BC_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DE_ST0:
    db 0FBh
    db 011h
    dw msg_HL_DE_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DE_ST1:
    db 0FBh
    db 011h
    dw msg_HL_DE_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DE_ST2:
    db 0FBh
    db 011h
    dw msg_HL_DE_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DE_POST:
    db 0FBh
    db 011h
    dw msg_HL_DE_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DE_LD:
    db 0FBh
    db 011h
    dw msg_HL_DE_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_HL_ST0:
    db 0FBh
    db 011h
    dw msg_HL_HL_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_HL_ST1:
    db 0FBh
    db 011h
    dw msg_HL_HL_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_HL_ST2:
    db 0FBh
    db 011h
    dw msg_HL_HL_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_HL_POST:
    db 0FBh
    db 011h
    dw msg_HL_HL_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_HL_LD:
    db 0FBh
    db 011h
    dw msg_HL_HL_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BC_ST0:
    db 0FBh
    db 011h
    dw msg_IX_BC_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BC_ST1:
    db 0FBh
    db 011h
    dw msg_IX_BC_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BC_ST2:
    db 0FBh
    db 011h
    dw msg_IX_BC_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BC_POST:
    db 0FBh
    db 011h
    dw msg_IX_BC_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BC_LD:
    db 0FBh
    db 011h
    dw msg_IX_BC_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DE_ST0:
    db 0FBh
    db 011h
    dw msg_IX_DE_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DE_ST1:
    db 0FBh
    db 011h
    dw msg_IX_DE_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DE_ST2:
    db 0FBh
    db 011h
    dw msg_IX_DE_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DE_POST:
    db 0FBh
    db 011h
    dw msg_IX_DE_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DE_LD:
    db 0FBh
    db 011h
    dw msg_IX_DE_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_HL_ST0:
    db 0FBh
    db 011h
    dw msg_IX_HL_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_HL_ST1:
    db 0FBh
    db 011h
    dw msg_IX_HL_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_HL_ST2:
    db 0FBh
    db 011h
    dw msg_IX_HL_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_HL_POST:
    db 0FBh
    db 011h
    dw msg_IX_HL_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_HL_LD:
    db 0FBh
    db 011h
    dw msg_IX_HL_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BC_ST0:
    db 0FBh
    db 011h
    dw msg_IY_BC_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BC_ST1:
    db 0FBh
    db 011h
    dw msg_IY_BC_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BC_ST2:
    db 0FBh
    db 011h
    dw msg_IY_BC_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BC_POST:
    db 0FBh
    db 011h
    dw msg_IY_BC_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BC_LD:
    db 0FBh
    db 011h
    dw msg_IY_BC_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DE_ST0:
    db 0FBh
    db 011h
    dw msg_IY_DE_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DE_ST1:
    db 0FBh
    db 011h
    dw msg_IY_DE_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DE_ST2:
    db 0FBh
    db 011h
    dw msg_IY_DE_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DE_POST:
    db 0FBh
    db 011h
    dw msg_IY_DE_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DE_LD:
    db 0FBh
    db 011h
    dw msg_IY_DE_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_HL_ST0:
    db 0FBh
    db 011h
    dw msg_IY_HL_ST0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_HL_ST1:
    db 0FBh
    db 011h
    dw msg_IY_HL_ST1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_HL_ST2:
    db 0FBh
    db 011h
    dw msg_IY_HL_ST2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_HL_POST:
    db 0FBh
    db 011h
    dw msg_IY_HL_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_HL_LD:
    db 0FBh
    db 011h
    dw msg_IY_HL_LD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,039h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,039h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_BC_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,043h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_HL_BC_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,043h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_HL_BC_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,043h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_HL_BC_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,043h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_HL_BC_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,043h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_HL_DE_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_HL_DE_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_HL_DE_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_HL_DE_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_HL_DE_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_HL_HL_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,04Ch,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_HL_HL_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,04Ch,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_HL_HL_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,04Ch,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_HL_HL_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,04Ch,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_HL_HL_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,04Ch,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IX_BC_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,043h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IX_BC_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,043h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IX_BC_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,043h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IX_BC_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,043h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IX_BC_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,043h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IX_DE_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IX_DE_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IX_DE_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IX_DE_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IX_DE_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IX_HL_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,04Ch,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IX_HL_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,04Ch,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IX_HL_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,04Ch,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IX_HL_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,04Ch,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IX_HL_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,04Ch,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IY_BC_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,043h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IY_BC_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,043h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IY_BC_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,043h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IY_BC_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,043h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IY_BC_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,043h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IY_DE_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IY_DE_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IY_DE_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IY_DE_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IY_DE_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,05Fh,04Ch,044h,00Dh,00Ah,024h
msg_IY_HL_ST0:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,04Ch,05Fh,053h,054h,030h,00Dh,00Ah,024h
msg_IY_HL_ST1:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,04Ch,05Fh,053h,054h,031h,00Dh,00Ah,024h
msg_IY_HL_ST2:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,04Ch,05Fh,053h,054h,032h,00Dh,00Ah,024h
msg_IY_HL_POST:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,04Ch,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IY_HL_LD:
    db 041h,044h,04Ch,031h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,04Ch,05Fh,04Ch,044h,00Dh,00Ah,024h
