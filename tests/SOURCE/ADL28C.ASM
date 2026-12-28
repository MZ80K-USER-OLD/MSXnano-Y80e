org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0C3h
    dw setup
short_callee:
    db 03Eh,051h,049h,0C9h
long_callee:
    db 03Eh,0A2h,05Bh,0C9h
setup:
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; PREFLIGHT_BANK3
    db 03Eh,037h
    db 032h
    dw probe
    db 000h
    db 03Eh,083h
    db 032h
    dw probe
    db 003h
    db 03Ah
    dw probe
    db 003h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,083h,0C2h
    dw fail_BANK3
    db 03Ah
    dw probe
    db 0FEh,037h,0C2h
    dw fail_ALIAS3
    db 021h,000h,000h,039h,022h
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; SAVE_SPL
    db 0EDh
    db 073h
    dw saved_spl
    db 000h
    db 031h,000h,080h,003h
    db 040h,0C3h
    dw check2
check2:
    db 040h,0CDh
    dw short_callee
return_SIS:
    db 032h
    dw result
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; SIS_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 03Ah,0FFh,07Fh,003h
    db 032h
    dw frame
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check3
check3:
    db 021h,000h,000h,039h,022h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 03Ah
    dw result
    db 0FEh,051h,0C2h
    dw fail_SIS_RETURN
    db 03Ah
    dw frame
    db 0FEh,002h,0C2h
    dw fail_SIS_FRAME0
    db 03Ah
    dw snap_spl
    db 0FEh,000h,0C2h
    dw fail_SIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,080h,0C2h
    dw fail_SIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_SIS_SPL2
    db 02Ah
    dw snap_sps
    db 0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_SIS_SPS
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; SIS_RESET_SPL
    db 031h,000h,080h,003h
    db 040h,0C3h
    dw check4
check4:
    db 052h,0CDh
    dw long_callee
    db 000h
return_SIL:
    db 032h
    dw result
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; SIL_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 03Ah,0FDh,07Fh,003h
    db 032h
    dw frame
    db 000h
    db 03Ah,0FEh,07Fh,003h
    db 032h
    dw frame+1
    db 000h
    db 03Ah,0FFh,07Fh,003h
    db 032h
    dw frame+2
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check5
check5:
    db 021h,000h,000h,039h,022h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 03Ah
    dw result
    db 0FEh,0A2h,0C2h
    dw fail_SIL_RETURN
    db 03Ah
    dw frame
    db 0FEh,002h,0C2h
    dw fail_SIL_FRAME0
    db 03Ah
    dw frame+1
    db 0FEh,0CFh,0C2h
    dw fail_SIL_FRAME1
    db 03Ah
    dw frame+2
    db 0FEh,001h,0C2h
    dw fail_SIL_FRAME2
    db 03Ah
    dw snap_spl
    db 0FEh,000h,0C2h
    dw fail_SIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,080h,0C2h
    dw fail_SIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_SIL_SPL2
    db 02Ah
    dw snap_sps
    db 0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_SIL_SPS
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; SIL_RESET_SPL
    db 031h,000h,080h,003h
    db 040h,0C3h
    dw check6
check6:
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; LIS
    db 049h,0CDh
    dw short_callee
return_LIS:
    db 032h
    dw result
    db 000h
    db 040h,0C3h
    dw check7
check7:
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; LIS_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 03Ah,0FEh,07Fh,003h
    db 032h
    dw frame
    db 000h
    db 03Ah,0FFh,07Fh,003h
    db 032h
    dw frame+1
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check8
check8:
    db 021h,000h,000h,039h,022h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 03Ah
    dw result
    db 0FEh,051h,0C2h
    dw fail_LIS_RETURN
    db 03Ah
    dw frame
    db 0FEh,003h,0C2h
    dw fail_LIS_FRAME0
    db 03Ah
    dw frame+1
    db 0FEh,000h,0C2h
    dw fail_LIS_FRAME1
    db 03Ah
    dw snap_spl
    db 0FEh,000h,0C2h
    dw fail_LIS_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,080h,0C2h
    dw fail_LIS_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_LIS_SPL2
    db 02Ah
    dw snap_sps
    db 0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_LIS_SPS
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; LIS_RESET_SPL
    db 031h,000h,080h,003h
    db 040h,0C3h
    dw check9
check9:
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; LIL
    db 05Bh,0CDh
    dw long_callee
    db 000h
return_LIL:
    db 032h
    dw result
    db 000h
    db 040h,0C3h
    dw check10
check10:
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; LIL_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 03Ah,0FCh,07Fh,003h
    db 032h
    dw frame
    db 000h
    db 03Ah,0FDh,07Fh,003h
    db 032h
    dw frame+1
    db 000h
    db 03Ah,0FEh,07Fh,003h
    db 032h
    dw frame+2
    db 000h
    db 03Ah,0FFh,07Fh,003h
    db 032h
    dw frame+3
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check11
check11:
    db 021h,000h,000h,039h,022h
    dw snap_sps
    db 0EDh,07Bh
    dw saved_sps
    db 03Ah
    dw result
    db 0FEh,0A2h,0C2h
    dw fail_LIL_RETURN
    db 03Ah
    dw frame
    db 0FEh,003h,0C2h
    dw fail_LIL_FRAME0
    db 03Ah
    dw frame+1
    db 0FEh,0F3h,0C2h
    dw fail_LIL_FRAME1
    db 03Ah
    dw frame+2
    db 0FEh,002h,0C2h
    dw fail_LIL_FRAME2
    db 03Ah
    dw frame+3
    db 0FEh,000h,0C2h
    dw fail_LIL_FRAME3
    db 03Ah
    dw snap_spl
    db 0FEh,000h,0C2h
    dw fail_LIL_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,080h,0C2h
    dw fail_LIL_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_LIL_SPL2
    db 02Ah
    dw snap_sps
    db 0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_LIL_SPS
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; LIL_RESET_SPL
    db 031h,000h,080h,003h
    db 040h,0C3h
    dw check12
check12:
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; RESTORE_SPL
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check13
check13:
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BANK3:
    db 0FBh
    db 011h
    dw msg_BANK3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ALIAS3:
    db 0FBh
    db 011h
    dw msg_ALIAS3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_RETURN:
    db 0FBh
    db 011h
    dw msg_SIS_RETURN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_FRAME0:
    db 0FBh
    db 011h
    dw msg_SIS_FRAME0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_SPL0:
    db 0FBh
    db 011h
    dw msg_SIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_SPL1:
    db 0FBh
    db 011h
    dw msg_SIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_SPL2:
    db 0FBh
    db 011h
    dw msg_SIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_SPS:
    db 0FBh
    db 011h
    dw msg_SIS_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_RETURN:
    db 0FBh
    db 011h
    dw msg_SIL_RETURN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_FRAME0:
    db 0FBh
    db 011h
    dw msg_SIL_FRAME0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_FRAME1:
    db 0FBh
    db 011h
    dw msg_SIL_FRAME1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_FRAME2:
    db 0FBh
    db 011h
    dw msg_SIL_FRAME2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_SPL0:
    db 0FBh
    db 011h
    dw msg_SIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_SPL1:
    db 0FBh
    db 011h
    dw msg_SIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_SPL2:
    db 0FBh
    db 011h
    dw msg_SIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_SPS:
    db 0FBh
    db 011h
    dw msg_SIL_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_RETURN:
    db 0FBh
    db 011h
    dw msg_LIS_RETURN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_FRAME0:
    db 0FBh
    db 011h
    dw msg_LIS_FRAME0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_FRAME1:
    db 0FBh
    db 011h
    dw msg_LIS_FRAME1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_SPL0:
    db 0FBh
    db 011h
    dw msg_LIS_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_SPL1:
    db 0FBh
    db 011h
    dw msg_LIS_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_SPL2:
    db 0FBh
    db 011h
    dw msg_LIS_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_SPS:
    db 0FBh
    db 011h
    dw msg_LIS_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_RETURN:
    db 0FBh
    db 011h
    dw msg_LIL_RETURN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_FRAME0:
    db 0FBh
    db 011h
    dw msg_LIL_FRAME0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_FRAME1:
    db 0FBh
    db 011h
    dw msg_LIL_FRAME1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_FRAME2:
    db 0FBh
    db 011h
    dw msg_LIL_FRAME2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_FRAME3:
    db 0FBh
    db 011h
    dw msg_LIL_FRAME3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_SPL0:
    db 0FBh
    db 011h
    dw msg_LIL_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_SPL1:
    db 0FBh
    db 011h
    dw msg_LIL_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_SPL2:
    db 0FBh
    db 011h
    dw msg_LIL_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_SPS:
    db 0FBh
    db 011h
    dw msg_LIL_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,038h,043h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,038h,043h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK3:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,033h,00Dh,00Ah,024h
msg_ALIAS3:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,033h,00Dh,00Ah,024h
msg_SIS_RETURN:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,052h,045h,054h,055h,052h,04Eh,00Dh,00Ah,024h
msg_SIS_FRAME0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,046h,052h,041h,04Dh,045h,030h,00Dh,00Ah,024h
msg_SIS_SPL0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_SIS_SPL1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_SIS_SPL2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_SIS_SPS:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,053h,050h,053h,00Dh,00Ah,024h
msg_SIL_RETURN:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,052h,045h,054h,055h,052h,04Eh,00Dh,00Ah,024h
msg_SIL_FRAME0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,030h,00Dh,00Ah,024h
msg_SIL_FRAME1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,031h,00Dh,00Ah,024h
msg_SIL_FRAME2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,032h,00Dh,00Ah,024h
msg_SIL_SPL0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_SIL_SPL1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_SIL_SPL2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_SIL_SPS:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,053h,050h,053h,00Dh,00Ah,024h
msg_LIS_RETURN:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,052h,045h,054h,055h,052h,04Eh,00Dh,00Ah,024h
msg_LIS_FRAME0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,046h,052h,041h,04Dh,045h,030h,00Dh,00Ah,024h
msg_LIS_FRAME1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,046h,052h,041h,04Dh,045h,031h,00Dh,00Ah,024h
msg_LIS_SPL0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_LIS_SPL1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_LIS_SPL2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_LIS_SPS:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,053h,050h,053h,00Dh,00Ah,024h
msg_LIL_RETURN:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,052h,045h,054h,055h,052h,04Eh,00Dh,00Ah,024h
msg_LIL_FRAME0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,030h,00Dh,00Ah,024h
msg_LIL_FRAME1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,031h,00Dh,00Ah,024h
msg_LIL_FRAME2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,032h,00Dh,00Ah,024h
msg_LIL_FRAME3:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,046h,052h,041h,04Dh,045h,033h,00Dh,00Ah,024h
msg_LIL_SPL0:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_LIL_SPL1:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_LIL_SPL2:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_LIL_SPS:
    db 041h,044h,04Ch,032h,038h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,053h,050h,053h,00Dh,00Ah,024h
saved_sps:
    db 000h,000h
saved_spl:
    db 000h,000h,000h
snap_spl:
    db 000h,000h,000h
result:
    db 000h
probe:
    db 000h
frame:
    db 000h,000h,000h,000h
snap_sps:
    db 000h,000h
