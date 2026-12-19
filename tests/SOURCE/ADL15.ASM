org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; BC_PUSH
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,002h,000h,002h
    db 031h,002h,000h,002h
    db 001h,080h,091h,002h
    db 0C5h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,080h,0C2h
    dw fail_BC_PUSH_LO
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; BC_PUSH_HI
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,091h,0C2h
    dw fail_BC_PUSH_HI
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; BC_PUSH_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,002h,0C2h
    dw fail_BC_PUSH_U
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; BC_PUSH_PRE
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,001h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,0A8h,0C2h
    dw fail_BC_PUSH_PRE
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; BC_PUSH_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,0A8h,0C2h
    dw fail_BC_PUSH_POST
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; BC_POP
    db 03Eh,062h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0C1h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,062h,0C2h
    dw fail_BC_POP
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; DE_PUSH
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,002h,000h,002h
    db 031h,002h,000h,002h
    db 011h,080h,091h,002h
    db 0D5h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,080h,0C2h
    dw fail_DE_PUSH_LO
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; DE_PUSH_HI
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,091h,0C2h
    dw fail_DE_PUSH_HI
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; DE_PUSH_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,002h,0C2h
    dw fail_DE_PUSH_U
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; DE_PUSH_PRE
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,001h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,0A8h,0C2h
    dw fail_DE_PUSH_PRE
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; DE_PUSH_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,0A8h,0C2h
    dw fail_DE_PUSH_POST
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; DE_POP
    db 03Eh,062h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0C1h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,062h,0C2h
    dw fail_DE_POP
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; HL_PUSH
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,002h,000h,002h
    db 031h,002h,000h,002h
    db 021h,080h,091h,002h
    db 0E5h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,080h,0C2h
    dw fail_HL_PUSH_LO
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; HL_PUSH_HI
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,091h,0C2h
    dw fail_HL_PUSH_HI
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; HL_PUSH_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,002h,0C2h
    dw fail_HL_PUSH_U
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; HL_PUSH_PRE
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,001h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,0A8h,0C2h
    dw fail_HL_PUSH_PRE
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; HL_PUSH_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,0A8h,0C2h
    dw fail_HL_PUSH_POST
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; HL_POP
    db 03Eh,062h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0C1h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,062h,0C2h
    dw fail_HL_POP
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IX_PUSH
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,002h,000h,002h
    db 031h,002h,000h,002h
    db 0DDh,021h,080h,091h,002h
    db 0DDh,0E5h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,080h,0C2h
    dw fail_IX_PUSH_LO
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_PUSH_HI
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,091h,0C2h
    dw fail_IX_PUSH_HI
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IX_PUSH_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,002h,0C2h
    dw fail_IX_PUSH_U
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IX_PUSH_PRE
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,001h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,0A8h,0C2h
    dw fail_IX_PUSH_PRE
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IX_PUSH_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,0A8h,0C2h
    dw fail_IX_PUSH_POST
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IX_POP
    db 03Eh,062h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0C1h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,062h,0C2h
    dw fail_IX_POP
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; IY_PUSH
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,002h,000h,002h
    db 031h,002h,000h,002h
    db 0FDh,021h,080h,091h,002h
    db 0FDh,0E5h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,080h,0C2h
    dw fail_IY_PUSH_LO
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; IY_PUSH_HI
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,091h,0C2h
    dw fail_IY_PUSH_HI
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; IY_PUSH_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,002h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,002h,0C2h
    dw fail_IY_PUSH_U
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; IY_PUSH_PRE
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,001h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,0A8h,0C2h
    dw fail_IY_PUSH_PRE
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; IY_PUSH_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,0A8h,0C2h
    dw fail_IY_PUSH_POST
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; IY_POP
    db 03Eh,062h
    db 032h,080h,091h,002h
    db 001h,000h,090h,001h
    db 0C1h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,062h,0C2h
    dw fail_IY_POP
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; DE_POP_DIRECT
    db 031h,0FFh,0FFh,001h
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,087h
    db 032h,080h,091h,002h
    db 011h,000h,090h,001h
    db 0D1h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,087h,0C2h
    dw fail_DE_POP_DIRECT
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; HL_POP_DIRECT
    db 031h,0FFh,0FFh,001h
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,087h
    db 032h,080h,091h,002h
    db 021h,000h,090h,001h
    db 0E1h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,087h,0C2h
    dw fail_HL_POP_DIRECT
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; IX_POP_DIRECT
    db 031h,0FFh,0FFh,001h
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,087h
    db 032h,080h,091h,002h
    db 0DDh,021h,000h,090h,001h
    db 0DDh,0E1h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check33
check33:
    db 0FEh,087h,0C2h
    dw fail_IX_POP_DIRECT
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; IY_POP_DIRECT
    db 031h,0FFh,0FFh,001h
    db 03Eh,080h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,002h
    db 032h,001h,000h,002h
    db 03Eh,087h
    db 032h,080h,091h,002h
    db 0FDh,021h,000h,090h,001h
    db 0FDh,0E1h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check34
check34:
    db 0FEh,087h,0C2h
    dw fail_IY_POP_DIRECT
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_PUSH_LO:
    db 0FBh
    db 011h
    dw msg_BC_PUSH_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_PUSH_HI:
    db 0FBh
    db 011h
    dw msg_BC_PUSH_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_PUSH_U:
    db 0FBh
    db 011h
    dw msg_BC_PUSH_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_PUSH_PRE:
    db 0FBh
    db 011h
    dw msg_BC_PUSH_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_PUSH_POST:
    db 0FBh
    db 011h
    dw msg_BC_PUSH_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_POP:
    db 0FBh
    db 011h
    dw msg_BC_POP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_PUSH_LO:
    db 0FBh
    db 011h
    dw msg_DE_PUSH_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_PUSH_HI:
    db 0FBh
    db 011h
    dw msg_DE_PUSH_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_PUSH_U:
    db 0FBh
    db 011h
    dw msg_DE_PUSH_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_PUSH_PRE:
    db 0FBh
    db 011h
    dw msg_DE_PUSH_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_PUSH_POST:
    db 0FBh
    db 011h
    dw msg_DE_PUSH_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_POP:
    db 0FBh
    db 011h
    dw msg_DE_POP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_PUSH_LO:
    db 0FBh
    db 011h
    dw msg_HL_PUSH_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_PUSH_HI:
    db 0FBh
    db 011h
    dw msg_HL_PUSH_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_PUSH_U:
    db 0FBh
    db 011h
    dw msg_HL_PUSH_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_PUSH_PRE:
    db 0FBh
    db 011h
    dw msg_HL_PUSH_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_PUSH_POST:
    db 0FBh
    db 011h
    dw msg_HL_PUSH_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_POP:
    db 0FBh
    db 011h
    dw msg_HL_POP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PUSH_LO:
    db 0FBh
    db 011h
    dw msg_IX_PUSH_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PUSH_HI:
    db 0FBh
    db 011h
    dw msg_IX_PUSH_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PUSH_U:
    db 0FBh
    db 011h
    dw msg_IX_PUSH_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PUSH_PRE:
    db 0FBh
    db 011h
    dw msg_IX_PUSH_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PUSH_POST:
    db 0FBh
    db 011h
    dw msg_IX_PUSH_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_POP:
    db 0FBh
    db 011h
    dw msg_IX_POP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PUSH_LO:
    db 0FBh
    db 011h
    dw msg_IY_PUSH_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PUSH_HI:
    db 0FBh
    db 011h
    dw msg_IY_PUSH_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PUSH_U:
    db 0FBh
    db 011h
    dw msg_IY_PUSH_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PUSH_PRE:
    db 0FBh
    db 011h
    dw msg_IY_PUSH_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PUSH_POST:
    db 0FBh
    db 011h
    dw msg_IY_PUSH_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_POP:
    db 0FBh
    db 011h
    dw msg_IY_POP
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_POP_DIRECT:
    db 0FBh
    db 011h
    dw msg_DE_POP_DIRECT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_POP_DIRECT:
    db 0FBh
    db 011h
    dw msg_HL_POP_DIRECT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_POP_DIRECT:
    db 0FBh
    db 011h
    dw msg_IX_POP_DIRECT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_POP_DIRECT:
    db 0FBh
    db 011h
    dw msg_IY_POP_DIRECT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,035h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,035h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BC_PUSH_LO:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,055h,053h,048h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_PUSH_HI:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,055h,053h,048h,05Fh,048h,049h,00Dh,00Ah,024h
msg_BC_PUSH_U:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,055h,053h,048h,05Fh,055h,00Dh,00Ah,024h
msg_BC_PUSH_PRE:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,055h,053h,048h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_BC_PUSH_POST:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,055h,053h,048h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_BC_POP:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,050h,04Fh,050h,00Dh,00Ah,024h
msg_DE_PUSH_LO:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,055h,053h,048h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_DE_PUSH_HI:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,055h,053h,048h,05Fh,048h,049h,00Dh,00Ah,024h
msg_DE_PUSH_U:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,055h,053h,048h,05Fh,055h,00Dh,00Ah,024h
msg_DE_PUSH_PRE:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,055h,053h,048h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_DE_PUSH_POST:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,055h,053h,048h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_DE_POP:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,04Fh,050h,00Dh,00Ah,024h
msg_HL_PUSH_LO:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,055h,053h,048h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_HL_PUSH_HI:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,055h,053h,048h,05Fh,048h,049h,00Dh,00Ah,024h
msg_HL_PUSH_U:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,055h,053h,048h,05Fh,055h,00Dh,00Ah,024h
msg_HL_PUSH_PRE:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,055h,053h,048h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_HL_PUSH_POST:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,055h,053h,048h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_HL_POP:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,04Fh,050h,00Dh,00Ah,024h
msg_IX_PUSH_LO:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,055h,053h,048h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IX_PUSH_HI:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,055h,053h,048h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IX_PUSH_U:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,055h,053h,048h,05Fh,055h,00Dh,00Ah,024h
msg_IX_PUSH_PRE:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,055h,053h,048h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_IX_PUSH_POST:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,055h,053h,048h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IX_POP:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,04Fh,050h,00Dh,00Ah,024h
msg_IY_PUSH_LO:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,055h,053h,048h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_IY_PUSH_HI:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,055h,053h,048h,05Fh,048h,049h,00Dh,00Ah,024h
msg_IY_PUSH_U:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,055h,053h,048h,05Fh,055h,00Dh,00Ah,024h
msg_IY_PUSH_PRE:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,055h,053h,048h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_IY_PUSH_POST:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,055h,053h,048h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_IY_POP:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,04Fh,050h,00Dh,00Ah,024h
msg_DE_POP_DIRECT:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,050h,04Fh,050h,05Fh,044h,049h,052h,045h,043h,054h,00Dh,00Ah,024h
msg_HL_POP_DIRECT:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,050h,04Fh,050h,05Fh,044h,049h,052h,045h,043h,054h,00Dh,00Ah,024h
msg_IX_POP_DIRECT:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,04Fh,050h,05Fh,044h,049h,052h,045h,043h,054h,00Dh,00Ah,024h
msg_IY_POP_DIRECT:
    db 041h,044h,04Ch,031h,035h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,04Fh,050h,05Fh,044h,049h,052h,045h,043h,054h,00Dh,00Ah,024h
