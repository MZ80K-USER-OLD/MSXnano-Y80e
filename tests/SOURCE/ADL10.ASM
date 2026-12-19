org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; HL_B_READ
    db 03Eh,030h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 046h
    db 03Eh,0A5h
    db 078h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,030h,0C2h
    dw fail_HL_B_READ
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; HL_B_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 006h,060h
    db 070h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,060h,0C2h
    dw fail_HL_B_WRITE
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; HL_C_READ
    db 03Eh,031h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 04Eh
    db 03Eh,0A5h
    db 079h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,031h,0C2h
    dw fail_HL_C_READ
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; HL_C_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 00Eh,061h
    db 071h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,061h,0C2h
    dw fail_HL_C_WRITE
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; HL_D_READ
    db 03Eh,032h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 056h
    db 03Eh,0A5h
    db 07Ah
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,032h,0C2h
    dw fail_HL_D_READ
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; HL_D_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 016h,062h
    db 072h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,062h,0C2h
    dw fail_HL_D_WRITE
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; HL_E_READ
    db 03Eh,033h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 05Eh
    db 03Eh,0A5h
    db 07Bh
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,033h,0C2h
    dw fail_HL_E_READ
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; HL_E_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 01Eh,063h
    db 073h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,063h,0C2h
    dw fail_HL_E_WRITE
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; HL_H_READ
    db 03Eh,034h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 066h
    db 03Eh,0A5h
    db 07Ch
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,034h,0C2h
    dw fail_HL_H_READ
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; HL_H_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 074h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,081h,0C2h
    dw fail_HL_H_WRITE
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; HL_L_READ
    db 03Eh,035h
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 06Eh
    db 03Eh,0A5h
    db 07Dh
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,035h,0C2h
    dw fail_HL_L_READ
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; HL_L_WRITE
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 075h
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,080h,0C2h
    dw fail_HL_L_WRITE
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; HL_IMM
    db 03Eh,09Ah
    db 032h,080h,081h,002h
    db 021h,080h,081h,002h
    db 036h
    db 05Ah
    db 03Eh,0A5h
    db 03Ah,080h,081h,002h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,05Ah,0C2h
    dw fail_HL_IMM
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IX_B_READ
    db 03Eh,030h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,046h,001h
    db 03Eh,0A5h
    db 078h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,030h,0C2h
    dw fail_IX_B_READ
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; IX_B_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 006h,060h
    db 0DDh,070h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,060h,0C2h
    dw fail_IX_B_WRITE
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IX_C_READ
    db 03Eh,031h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,04Eh,001h
    db 03Eh,0A5h
    db 079h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,031h,0C2h
    dw fail_IX_C_READ
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; IX_C_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 00Eh,061h
    db 0DDh,071h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,061h,0C2h
    dw fail_IX_C_WRITE
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; IX_D_READ
    db 03Eh,032h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,056h,001h
    db 03Eh,0A5h
    db 07Ah
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,032h,0C2h
    dw fail_IX_D_READ
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IX_D_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 016h,062h
    db 0DDh,072h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,062h,0C2h
    dw fail_IX_D_WRITE
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_E_READ
    db 03Eh,033h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,05Eh,001h
    db 03Eh,0A5h
    db 07Bh
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,033h,0C2h
    dw fail_IX_E_READ
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IX_E_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 01Eh,063h
    db 0DDh,073h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,063h,0C2h
    dw fail_IX_E_WRITE
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IX_H_READ
    db 03Eh,034h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,066h,001h
    db 03Eh,0A5h
    db 07Ch
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,034h,0C2h
    dw fail_IX_H_READ
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IX_H_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 026h,064h
    db 0DDh,074h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,064h,0C2h
    dw fail_IX_H_WRITE
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IX_L_READ
    db 03Eh,035h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,06Eh,001h
    db 03Eh,0A5h
    db 07Dh
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,035h,0C2h
    dw fail_IX_L_READ
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; IX_L_WRITE
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 02Eh,065h
    db 0DDh,075h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,065h,0C2h
    dw fail_IX_L_WRITE
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; IX_IMM
    db 03Eh,09Ah
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,036h,001h
    db 05Ah
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,05Ah,0C2h
    dw fail_IX_IMM
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; IY_B_READ
    db 03Eh,030h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,046h,0FFh
    db 03Eh,0A5h
    db 078h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,030h,0C2h
    dw fail_IY_B_READ
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; IY_B_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 006h,060h
    db 0FDh,070h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,060h,0C2h
    dw fail_IY_B_WRITE
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; IY_C_READ
    db 03Eh,031h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,04Eh,0FFh
    db 03Eh,0A5h
    db 079h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,031h,0C2h
    dw fail_IY_C_READ
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; IY_C_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 00Eh,061h
    db 0FDh,071h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,061h,0C2h
    dw fail_IY_C_WRITE
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; IY_D_READ
    db 03Eh,032h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,056h,0FFh
    db 03Eh,0A5h
    db 07Ah
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,032h,0C2h
    dw fail_IY_D_READ
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; IY_D_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 016h,062h
    db 0FDh,072h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,062h,0C2h
    dw fail_IY_D_WRITE
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; IY_E_READ
    db 03Eh,033h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,05Eh,0FFh
    db 03Eh,0A5h
    db 07Bh
    db 040h,0C3h
    dw check33
check33:
    db 0FEh,033h,0C2h
    dw fail_IY_E_READ
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; IY_E_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 01Eh,063h
    db 0FDh,073h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,063h,0C2h
    dw fail_IY_E_WRITE
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; IY_H_READ
    db 03Eh,034h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,066h,0FFh
    db 03Eh,0A5h
    db 07Ch
    db 040h,0C3h
    dw check35
check35:
    db 0FEh,034h,0C2h
    dw fail_IY_H_READ
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; IY_H_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 026h,064h
    db 0FDh,074h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check36
check36:
    db 0FEh,064h,0C2h
    dw fail_IY_H_WRITE
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; IY_L_READ
    db 03Eh,035h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,06Eh,0FFh
    db 03Eh,0A5h
    db 07Dh
    db 040h,0C3h
    dw check37
check37:
    db 0FEh,035h,0C2h
    dw fail_IY_L_READ
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; IY_L_WRITE
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 02Eh,065h
    db 0FDh,075h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check38
check38:
    db 0FEh,065h,0C2h
    dw fail_IY_L_WRITE
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; IY_IMM
    db 03Eh,09Ah
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,036h,0FFh
    db 05Ah
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check39
check39:
    db 0FEh,05Ah,0C2h
    dw fail_IY_IMM
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_B_READ:
    db 0FBh
    db 011h
    dw msg_HL_B_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_B_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_B_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_C_READ:
    db 0FBh
    db 011h
    dw msg_HL_C_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_C_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_C_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_D_READ:
    db 0FBh
    db 011h
    dw msg_HL_D_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_D_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_D_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_E_READ:
    db 0FBh
    db 011h
    dw msg_HL_E_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_E_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_E_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_H_READ:
    db 0FBh
    db 011h
    dw msg_HL_H_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_H_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_H_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_L_READ:
    db 0FBh
    db 011h
    dw msg_HL_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_L_WRITE:
    db 0FBh
    db 011h
    dw msg_HL_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_IMM:
    db 0FBh
    db 011h
    dw msg_HL_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_B_READ:
    db 0FBh
    db 011h
    dw msg_IX_B_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_B_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_B_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_C_READ:
    db 0FBh
    db 011h
    dw msg_IX_C_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_C_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_C_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_D_READ:
    db 0FBh
    db 011h
    dw msg_IX_D_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_D_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_D_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_E_READ:
    db 0FBh
    db 011h
    dw msg_IX_E_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_E_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_E_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_H_READ:
    db 0FBh
    db 011h
    dw msg_IX_H_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_H_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_H_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_L_READ:
    db 0FBh
    db 011h
    dw msg_IX_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_L_WRITE:
    db 0FBh
    db 011h
    dw msg_IX_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_IMM:
    db 0FBh
    db 011h
    dw msg_IX_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_B_READ:
    db 0FBh
    db 011h
    dw msg_IY_B_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_B_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_B_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_C_READ:
    db 0FBh
    db 011h
    dw msg_IY_C_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_C_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_C_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_D_READ:
    db 0FBh
    db 011h
    dw msg_IY_D_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_D_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_D_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_E_READ:
    db 0FBh
    db 011h
    dw msg_IY_E_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_E_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_E_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_H_READ:
    db 0FBh
    db 011h
    dw msg_IY_H_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_H_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_H_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_L_READ:
    db 0FBh
    db 011h
    dw msg_IY_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_L_WRITE:
    db 0FBh
    db 011h
    dw msg_IY_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_IMM:
    db 0FBh
    db 011h
    dw msg_IY_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,030h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,030h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_B_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_B_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_C_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,043h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_C_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,043h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_D_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_D_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_E_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,045h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_E_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,045h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_H_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_H_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,048h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_L_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_L_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_IMM:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IX_B_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_B_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_C_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_C_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_D_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_D_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_E_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,045h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_E_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,045h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_H_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_H_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,048h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_L_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_L_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_IMM:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IY_B_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_B_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_C_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_C_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_D_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_D_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_E_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,045h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_E_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,045h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_H_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_H_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,048h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_L_READ:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_L_WRITE:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_IMM:
    db 041h,044h,04Ch,031h,030h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
