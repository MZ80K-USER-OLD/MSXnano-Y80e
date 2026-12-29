org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0EDh,073h
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; SAVE_SPL
    db 0EDh
    db 073h
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check1
check1:
; Z_DEF: SPS=12FE SPL=0365A7; selected product=11DC
    db 031h,0FEh,012h
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; Z_DEF
    db 031h,0A7h,065h,003h
    db 040h,0C3h
    dw check2
check2:
    db 0AFh,037h,03Eh,05Ah
    db 0EDh,07Ch
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; Z_DEF_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check3
check3:
    db 0C2h
    dw fail_Z_DEF_Z
    db 0D2h
    dw fail_Z_DEF_C
    db 0E2h
    dw fail_Z_DEF_PV
    db 0FAh
    dw fail_Z_DEF_S
    db 0FEh,05Ah,0C2h
    dw fail_Z_DEF_A
    db 03Ah
    dw snap_sps
    db 0FEh,0DCh,0C2h
    dw fail_Z_DEF_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,011h,0C2h
    dw fail_Z_DEF_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0A7h,0C2h
    dw fail_Z_DEF_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,065h,0C2h
    dw fail_Z_DEF_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_Z_DEF_SPL2
; Z_SIS: SPS=00FF SPL=02FFFE; selected product=0000
    db 031h,0FFh,000h
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; Z_SIS
    db 031h,0FEh,0FFh,002h
    db 040h,0C3h
    dw check4
check4:
    db 0AFh,037h,03Eh,05Ah
    db 040h
    db 0EDh,07Ch
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; Z_SIS_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check5
check5:
    db 0C2h
    dw fail_Z_SIS_Z
    db 0D2h
    dw fail_Z_SIS_C
    db 0E2h
    dw fail_Z_SIS_PV
    db 0FAh
    dw fail_Z_SIS_S
    db 0FEh,05Ah,0C2h
    dw fail_Z_SIS_A
    db 03Ah
    dw snap_sps
    db 0FEh,000h,0C2h
    dw fail_Z_SIS_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,000h,0C2h
    dw fail_Z_SIS_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0FEh,0C2h
    dw fail_Z_SIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,0FFh,0C2h
    dw fail_Z_SIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,002h,0C2h
    dw fail_Z_SIS_SPL2
; Z_LIS: SPS=FFFE SPL=0180FF; selected product=7F80
    db 031h,0FEh,0FFh
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; Z_LIS
    db 031h,0FFh,080h,001h
    db 040h,0C3h
    dw check6
check6:
    db 0AFh,037h,03Eh,05Ah
    db 049h
    db 0EDh,07Ch
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; Z_LIS_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check7
check7:
    db 0C2h
    dw fail_Z_LIS_Z
    db 0D2h
    dw fail_Z_LIS_C
    db 0E2h
    dw fail_Z_LIS_PV
    db 0FAh
    dw fail_Z_LIS_S
    db 0FEh,05Ah,0C2h
    dw fail_Z_LIS_A
    db 03Ah
    dw snap_sps
    db 0FEh,0FEh,0C2h
    dw fail_Z_LIS_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,0FFh,0C2h
    dw fail_Z_LIS_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,080h,0C2h
    dw fail_Z_LIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,07Fh,0C2h
    dw fail_Z_LIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,001h,0C2h
    dw fail_Z_LIS_SPL2
; Z_SIL: SPS=8181 SPL=0400AB; selected product=4101
    db 031h,081h,081h
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; Z_SIL
    db 031h,0ABh,000h,004h
    db 040h,0C3h
    dw check8
check8:
    db 0AFh,037h,03Eh,05Ah
    db 052h
    db 0EDh,07Ch
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; Z_SIL_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check9
check9:
    db 0C2h
    dw fail_Z_SIL_Z
    db 0D2h
    dw fail_Z_SIL_C
    db 0E2h
    dw fail_Z_SIL_PV
    db 0FAh
    dw fail_Z_SIL_S
    db 0FEh,05Ah,0C2h
    dw fail_Z_SIL_A
    db 03Ah
    dw snap_sps
    db 0FEh,001h,0C2h
    dw fail_Z_SIL_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,041h,0C2h
    dw fail_Z_SIL_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0ABh,0C2h
    dw fail_Z_SIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,000h,0C2h
    dw fail_Z_SIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,004h,0C2h
    dw fail_Z_SIL_SPL2
; Z_LIL: SPS=0203 SPL=03FFFF; selected product=FE01
    db 031h,003h,002h
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; Z_LIL
    db 031h,0FFh,0FFh,003h
    db 040h,0C3h
    dw check10
check10:
    db 0AFh,037h,03Eh,05Ah
    db 05Bh
    db 0EDh,07Ch
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; Z_LIL_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check11
check11:
    db 0C2h
    dw fail_Z_LIL_Z
    db 0D2h
    dw fail_Z_LIL_C
    db 0E2h
    dw fail_Z_LIL_PV
    db 0FAh
    dw fail_Z_LIL_S
    db 0FEh,05Ah,0C2h
    dw fail_Z_LIL_A
    db 03Ah
    dw snap_sps
    db 0FEh,003h,0C2h
    dw fail_Z_LIL_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,002h,0C2h
    dw fail_Z_LIL_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,001h,0C2h
    dw fail_Z_LIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,0FEh,0C2h
    dw fail_Z_LIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_Z_LIL_SPL2
; A_DEF: SPS=12FE SPL=0365A7; selected product=41E3
    db 031h,0FEh,012h
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; A_DEF
    db 031h,0A7h,065h,003h
    db 0AFh,037h,03Eh,05Ah
    db 0EDh,07Ch
    db 040h,0C3h
    dw check12
check12:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; A_DEF_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check13
check13:
    db 0C2h
    dw fail_A_DEF_Z
    db 0D2h
    dw fail_A_DEF_C
    db 0E2h
    dw fail_A_DEF_PV
    db 0FAh
    dw fail_A_DEF_S
    db 0FEh,05Ah,0C2h
    dw fail_A_DEF_A
    db 03Ah
    dw snap_sps
    db 0FEh,0FEh,0C2h
    dw fail_A_DEF_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,012h,0C2h
    dw fail_A_DEF_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0E3h,0C2h
    dw fail_A_DEF_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,041h,0C2h
    dw fail_A_DEF_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_A_DEF_SPL2
; A_SIS: SPS=00FF SPL=02FFFE; selected product=0000
    db 031h,0FFh,000h
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; A_SIS
    db 031h,0FEh,0FFh,002h
    db 0AFh,037h,03Eh,05Ah
    db 040h
    db 0EDh,07Ch
    db 040h,0C3h
    dw check14
check14:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; A_SIS_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check15
check15:
    db 0C2h
    dw fail_A_SIS_Z
    db 0D2h
    dw fail_A_SIS_C
    db 0E2h
    dw fail_A_SIS_PV
    db 0FAh
    dw fail_A_SIS_S
    db 0FEh,05Ah,0C2h
    dw fail_A_SIS_A
    db 03Ah
    dw snap_sps
    db 0FEh,000h,0C2h
    dw fail_A_SIS_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,000h,0C2h
    dw fail_A_SIS_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0FEh,0C2h
    dw fail_A_SIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,0FFh,0C2h
    dw fail_A_SIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,002h,0C2h
    dw fail_A_SIS_SPL2
; A_LIS: SPS=FFFE SPL=0180FF; selected product=7F80
    db 031h,0FEh,0FFh
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; A_LIS
    db 031h,0FFh,080h,001h
    db 0AFh,037h,03Eh,05Ah
    db 049h
    db 0EDh,07Ch
    db 040h,0C3h
    dw check16
check16:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; A_LIS_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check17
check17:
    db 0C2h
    dw fail_A_LIS_Z
    db 0D2h
    dw fail_A_LIS_C
    db 0E2h
    dw fail_A_LIS_PV
    db 0FAh
    dw fail_A_LIS_S
    db 0FEh,05Ah,0C2h
    dw fail_A_LIS_A
    db 03Ah
    dw snap_sps
    db 0FEh,0FEh,0C2h
    dw fail_A_LIS_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,0FFh,0C2h
    dw fail_A_LIS_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,080h,0C2h
    dw fail_A_LIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,07Fh,0C2h
    dw fail_A_LIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,001h,0C2h
    dw fail_A_LIS_SPL2
; A_SIL: SPS=8181 SPL=0400AB; selected product=4101
    db 031h,081h,081h
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; A_SIL
    db 031h,0ABh,000h,004h
    db 0AFh,037h,03Eh,05Ah
    db 052h
    db 0EDh,07Ch
    db 040h,0C3h
    dw check18
check18:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; A_SIL_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check19
check19:
    db 0C2h
    dw fail_A_SIL_Z
    db 0D2h
    dw fail_A_SIL_C
    db 0E2h
    dw fail_A_SIL_PV
    db 0FAh
    dw fail_A_SIL_S
    db 0FEh,05Ah,0C2h
    dw fail_A_SIL_A
    db 03Ah
    dw snap_sps
    db 0FEh,001h,0C2h
    dw fail_A_SIL_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,041h,0C2h
    dw fail_A_SIL_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,0ABh,0C2h
    dw fail_A_SIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,000h,0C2h
    dw fail_A_SIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,004h,0C2h
    dw fail_A_SIL_SPL2
; A_LIL: SPS=0203 SPL=03FFFF; selected product=FE01
    db 031h,003h,002h
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; A_LIL
    db 031h,0FFh,0FFh,003h
    db 0AFh,037h,03Eh,05Ah
    db 05Bh
    db 0EDh,07Ch
    db 040h,0C3h
    dw check20
check20:
    db 0EDh,073h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; A_LIL_SAVE
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check21
check21:
    db 0C2h
    dw fail_A_LIL_Z
    db 0D2h
    dw fail_A_LIL_C
    db 0E2h
    dw fail_A_LIL_PV
    db 0FAh
    dw fail_A_LIL_S
    db 0FEh,05Ah,0C2h
    dw fail_A_LIL_A
    db 03Ah
    dw snap_sps
    db 0FEh,003h,0C2h
    dw fail_A_LIL_SPS0
    db 03Ah
    dw snap_sps+1
    db 0FEh,002h,0C2h
    dw fail_A_LIL_SPS1
    db 03Ah
    dw snap_spl
    db 0FEh,001h,0C2h
    dw fail_A_LIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,0FEh,0C2h
    dw fail_A_LIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_A_LIL_SPL2
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_Z:
    db 0FBh
    db 011h
    dw msg_Z_DEF_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_C:
    db 0FBh
    db 011h
    dw msg_Z_DEF_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_PV:
    db 0FBh
    db 011h
    dw msg_Z_DEF_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_S:
    db 0FBh
    db 011h
    dw msg_Z_DEF_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_A:
    db 0FBh
    db 011h
    dw msg_Z_DEF_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_SPS0:
    db 0FBh
    db 011h
    dw msg_Z_DEF_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_SPS1:
    db 0FBh
    db 011h
    dw msg_Z_DEF_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_SPL0:
    db 0FBh
    db 011h
    dw msg_Z_DEF_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_SPL1:
    db 0FBh
    db 011h
    dw msg_Z_DEF_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_DEF_SPL2:
    db 0FBh
    db 011h
    dw msg_Z_DEF_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_Z:
    db 0FBh
    db 011h
    dw msg_Z_SIS_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_C:
    db 0FBh
    db 011h
    dw msg_Z_SIS_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_PV:
    db 0FBh
    db 011h
    dw msg_Z_SIS_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_S:
    db 0FBh
    db 011h
    dw msg_Z_SIS_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_A:
    db 0FBh
    db 011h
    dw msg_Z_SIS_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_SPS0:
    db 0FBh
    db 011h
    dw msg_Z_SIS_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_SPS1:
    db 0FBh
    db 011h
    dw msg_Z_SIS_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_SPL0:
    db 0FBh
    db 011h
    dw msg_Z_SIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_SPL1:
    db 0FBh
    db 011h
    dw msg_Z_SIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIS_SPL2:
    db 0FBh
    db 011h
    dw msg_Z_SIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_Z:
    db 0FBh
    db 011h
    dw msg_Z_LIS_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_C:
    db 0FBh
    db 011h
    dw msg_Z_LIS_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_PV:
    db 0FBh
    db 011h
    dw msg_Z_LIS_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_S:
    db 0FBh
    db 011h
    dw msg_Z_LIS_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_A:
    db 0FBh
    db 011h
    dw msg_Z_LIS_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_SPS0:
    db 0FBh
    db 011h
    dw msg_Z_LIS_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_SPS1:
    db 0FBh
    db 011h
    dw msg_Z_LIS_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_SPL0:
    db 0FBh
    db 011h
    dw msg_Z_LIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_SPL1:
    db 0FBh
    db 011h
    dw msg_Z_LIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIS_SPL2:
    db 0FBh
    db 011h
    dw msg_Z_LIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_Z:
    db 0FBh
    db 011h
    dw msg_Z_SIL_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_C:
    db 0FBh
    db 011h
    dw msg_Z_SIL_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_PV:
    db 0FBh
    db 011h
    dw msg_Z_SIL_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_S:
    db 0FBh
    db 011h
    dw msg_Z_SIL_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_A:
    db 0FBh
    db 011h
    dw msg_Z_SIL_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_SPS0:
    db 0FBh
    db 011h
    dw msg_Z_SIL_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_SPS1:
    db 0FBh
    db 011h
    dw msg_Z_SIL_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_SPL0:
    db 0FBh
    db 011h
    dw msg_Z_SIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_SPL1:
    db 0FBh
    db 011h
    dw msg_Z_SIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_SIL_SPL2:
    db 0FBh
    db 011h
    dw msg_Z_SIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_Z:
    db 0FBh
    db 011h
    dw msg_Z_LIL_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_C:
    db 0FBh
    db 011h
    dw msg_Z_LIL_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_PV:
    db 0FBh
    db 011h
    dw msg_Z_LIL_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_S:
    db 0FBh
    db 011h
    dw msg_Z_LIL_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_A:
    db 0FBh
    db 011h
    dw msg_Z_LIL_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_SPS0:
    db 0FBh
    db 011h
    dw msg_Z_LIL_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_SPS1:
    db 0FBh
    db 011h
    dw msg_Z_LIL_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_SPL0:
    db 0FBh
    db 011h
    dw msg_Z_LIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_SPL1:
    db 0FBh
    db 011h
    dw msg_Z_LIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_LIL_SPL2:
    db 0FBh
    db 011h
    dw msg_Z_LIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_Z:
    db 0FBh
    db 011h
    dw msg_A_DEF_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_C:
    db 0FBh
    db 011h
    dw msg_A_DEF_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_PV:
    db 0FBh
    db 011h
    dw msg_A_DEF_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_S:
    db 0FBh
    db 011h
    dw msg_A_DEF_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_A:
    db 0FBh
    db 011h
    dw msg_A_DEF_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_SPS0:
    db 0FBh
    db 011h
    dw msg_A_DEF_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_SPS1:
    db 0FBh
    db 011h
    dw msg_A_DEF_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_SPL0:
    db 0FBh
    db 011h
    dw msg_A_DEF_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_SPL1:
    db 0FBh
    db 011h
    dw msg_A_DEF_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_DEF_SPL2:
    db 0FBh
    db 011h
    dw msg_A_DEF_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_Z:
    db 0FBh
    db 011h
    dw msg_A_SIS_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_C:
    db 0FBh
    db 011h
    dw msg_A_SIS_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_PV:
    db 0FBh
    db 011h
    dw msg_A_SIS_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_S:
    db 0FBh
    db 011h
    dw msg_A_SIS_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_A:
    db 0FBh
    db 011h
    dw msg_A_SIS_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_SPS0:
    db 0FBh
    db 011h
    dw msg_A_SIS_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_SPS1:
    db 0FBh
    db 011h
    dw msg_A_SIS_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_SPL0:
    db 0FBh
    db 011h
    dw msg_A_SIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_SPL1:
    db 0FBh
    db 011h
    dw msg_A_SIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIS_SPL2:
    db 0FBh
    db 011h
    dw msg_A_SIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_Z:
    db 0FBh
    db 011h
    dw msg_A_LIS_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_C:
    db 0FBh
    db 011h
    dw msg_A_LIS_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_PV:
    db 0FBh
    db 011h
    dw msg_A_LIS_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_S:
    db 0FBh
    db 011h
    dw msg_A_LIS_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_A:
    db 0FBh
    db 011h
    dw msg_A_LIS_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_SPS0:
    db 0FBh
    db 011h
    dw msg_A_LIS_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_SPS1:
    db 0FBh
    db 011h
    dw msg_A_LIS_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_SPL0:
    db 0FBh
    db 011h
    dw msg_A_LIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_SPL1:
    db 0FBh
    db 011h
    dw msg_A_LIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIS_SPL2:
    db 0FBh
    db 011h
    dw msg_A_LIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_Z:
    db 0FBh
    db 011h
    dw msg_A_SIL_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_C:
    db 0FBh
    db 011h
    dw msg_A_SIL_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_PV:
    db 0FBh
    db 011h
    dw msg_A_SIL_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_S:
    db 0FBh
    db 011h
    dw msg_A_SIL_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_A:
    db 0FBh
    db 011h
    dw msg_A_SIL_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_SPS0:
    db 0FBh
    db 011h
    dw msg_A_SIL_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_SPS1:
    db 0FBh
    db 011h
    dw msg_A_SIL_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_SPL0:
    db 0FBh
    db 011h
    dw msg_A_SIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_SPL1:
    db 0FBh
    db 011h
    dw msg_A_SIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_SIL_SPL2:
    db 0FBh
    db 011h
    dw msg_A_SIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_Z:
    db 0FBh
    db 011h
    dw msg_A_LIL_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_C:
    db 0FBh
    db 011h
    dw msg_A_LIL_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_PV:
    db 0FBh
    db 011h
    dw msg_A_LIL_PV
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_S:
    db 0FBh
    db 011h
    dw msg_A_LIL_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_A:
    db 0FBh
    db 011h
    dw msg_A_LIL_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_SPS0:
    db 0FBh
    db 011h
    dw msg_A_LIL_SPS0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_SPS1:
    db 0FBh
    db 011h
    dw msg_A_LIL_SPS1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_SPL0:
    db 0FBh
    db 011h
    dw msg_A_LIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_SPL1:
    db 0FBh
    db 011h
    dw msg_A_LIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_A_LIL_SPL2:
    db 0FBh
    db 011h
    dw msg_A_LIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,038h,053h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,038h,053h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_Z_DEF_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,05Ah,00Dh,00Ah,024h
msg_Z_DEF_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,043h,00Dh,00Ah,024h
msg_Z_DEF_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,050h,056h,00Dh,00Ah,024h
msg_Z_DEF_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,00Dh,00Ah,024h
msg_Z_DEF_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,041h,00Dh,00Ah,024h
msg_Z_DEF_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_Z_DEF_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_Z_DEF_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_Z_DEF_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_Z_DEF_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_Z_SIS_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,05Ah,00Dh,00Ah,024h
msg_Z_SIS_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,043h,00Dh,00Ah,024h
msg_Z_SIS_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,050h,056h,00Dh,00Ah,024h
msg_Z_SIS_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,00Dh,00Ah,024h
msg_Z_SIS_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,041h,00Dh,00Ah,024h
msg_Z_SIS_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_Z_SIS_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_Z_SIS_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_Z_SIS_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_Z_SIS_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_Z_LIS_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,05Ah,00Dh,00Ah,024h
msg_Z_LIS_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,043h,00Dh,00Ah,024h
msg_Z_LIS_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,050h,056h,00Dh,00Ah,024h
msg_Z_LIS_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,00Dh,00Ah,024h
msg_Z_LIS_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,041h,00Dh,00Ah,024h
msg_Z_LIS_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_Z_LIS_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_Z_LIS_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_Z_LIS_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_Z_LIS_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_Z_SIL_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,05Ah,00Dh,00Ah,024h
msg_Z_SIL_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,043h,00Dh,00Ah,024h
msg_Z_SIL_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,050h,056h,00Dh,00Ah,024h
msg_Z_SIL_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,00Dh,00Ah,024h
msg_Z_SIL_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,041h,00Dh,00Ah,024h
msg_Z_SIL_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_Z_SIL_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_Z_SIL_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_Z_SIL_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_Z_SIL_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_Z_LIL_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,05Ah,00Dh,00Ah,024h
msg_Z_LIL_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,043h,00Dh,00Ah,024h
msg_Z_LIL_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,050h,056h,00Dh,00Ah,024h
msg_Z_LIL_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,00Dh,00Ah,024h
msg_Z_LIL_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,041h,00Dh,00Ah,024h
msg_Z_LIL_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_Z_LIL_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_Z_LIL_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_Z_LIL_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_Z_LIL_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_A_DEF_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,05Ah,00Dh,00Ah,024h
msg_A_DEF_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,043h,00Dh,00Ah,024h
msg_A_DEF_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,050h,056h,00Dh,00Ah,024h
msg_A_DEF_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,00Dh,00Ah,024h
msg_A_DEF_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,041h,00Dh,00Ah,024h
msg_A_DEF_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_A_DEF_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_A_DEF_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_A_DEF_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_A_DEF_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,044h,045h,046h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_A_SIS_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,05Ah,00Dh,00Ah,024h
msg_A_SIS_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,043h,00Dh,00Ah,024h
msg_A_SIS_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,050h,056h,00Dh,00Ah,024h
msg_A_SIS_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,00Dh,00Ah,024h
msg_A_SIS_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,041h,00Dh,00Ah,024h
msg_A_SIS_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_A_SIS_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_A_SIS_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_A_SIS_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_A_SIS_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_A_LIS_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,05Ah,00Dh,00Ah,024h
msg_A_LIS_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,043h,00Dh,00Ah,024h
msg_A_LIS_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,050h,056h,00Dh,00Ah,024h
msg_A_LIS_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,00Dh,00Ah,024h
msg_A_LIS_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,041h,00Dh,00Ah,024h
msg_A_LIS_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_A_LIS_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_A_LIS_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_A_LIS_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_A_LIS_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_A_SIL_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,05Ah,00Dh,00Ah,024h
msg_A_SIL_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,043h,00Dh,00Ah,024h
msg_A_SIL_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,050h,056h,00Dh,00Ah,024h
msg_A_SIL_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,00Dh,00Ah,024h
msg_A_SIL_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,041h,00Dh,00Ah,024h
msg_A_SIL_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_A_SIL_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_A_SIL_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_A_SIL_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_A_SIL_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,053h,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_A_LIL_Z:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,05Ah,00Dh,00Ah,024h
msg_A_LIL_C:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,043h,00Dh,00Ah,024h
msg_A_LIL_PV:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,050h,056h,00Dh,00Ah,024h
msg_A_LIL_S:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,00Dh,00Ah,024h
msg_A_LIL_A:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,041h,00Dh,00Ah,024h
msg_A_LIL_SPS0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,053h,030h,00Dh,00Ah,024h
msg_A_LIL_SPS1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,053h,031h,00Dh,00Ah,024h
msg_A_LIL_SPL0:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_A_LIL_SPL1:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_A_LIL_SPL2:
    db 041h,044h,04Ch,031h,038h,053h,020h,046h,041h,049h,04Ch,020h,041h,05Fh,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
saved_sps:
    db 000h,000h
saved_spl:
    db 000h,000h,000h
snap_sps:
    db 000h,000h
snap_spl:
    db 000h,000h,000h
