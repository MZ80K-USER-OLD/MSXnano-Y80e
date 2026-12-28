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
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; SAVE
    db 0EDh
    db 073h
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check2
check2:
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; RETI_S
    db 03Eh,002h
    db 032h,000h,081h,003h
    db 021h
    dw target_RETI_S
    db 000h
    db 022h,001h,081h,003h
    db 031h,000h,081h,003h
    db 05Bh,0EDh,04Dh
target_RETI_S:
    db 03Eh,05Ah
    db 032h
    dw result
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; RETI_S_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check4
check4:
    db 03Ah
    dw result
    db 0FEh,05Ah,0C2h
    dw fail_RETI_S_PC
    db 03Ah
    dw snap_spl
    db 0FEh,003h,0C2h
    dw fail_RETI_S_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,081h,0C2h
    dw fail_RETI_S_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_RETI_S_SP2
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; RETI_L
    db 03Eh,003h
    db 032h,000h,081h,003h
    db 021h
    dw target_RETI_L
    db 000h
    db 022h,001h,081h,003h
    db 031h,000h,081h,003h
    db 05Bh,0EDh,04Dh
target_RETI_L:
    db 03Eh,0A5h
    db 032h
    dw result
    db 000h
    db 040h,0C3h
    dw arrive_RETI_L
arrive_RETI_L:
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; RETI_L_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check6
check6:
    db 03Ah
    dw result
    db 0FEh,0A5h,0C2h
    dw fail_RETI_L_PC
    db 03Ah
    dw snap_spl
    db 0FEh,004h,0C2h
    dw fail_RETI_L_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,081h,0C2h
    dw fail_RETI_L_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_RETI_L_SP2
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; RETN_S
    db 03Eh,002h
    db 032h,000h,081h,003h
    db 021h
    dw target_RETN_S
    db 000h
    db 022h,001h,081h,003h
    db 031h,000h,081h,003h
    db 05Bh,0EDh,045h
target_RETN_S:
    db 03Eh,05Ah
    db 032h
    dw result
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; RETN_S_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check8
check8:
    db 03Ah
    dw result
    db 0FEh,05Ah,0C2h
    dw fail_RETN_S_PC
    db 03Ah
    dw snap_spl
    db 0FEh,003h,0C2h
    dw fail_RETN_S_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,081h,0C2h
    dw fail_RETN_S_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_RETN_S_SP2
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; RETN_L
    db 03Eh,003h
    db 032h,000h,081h,003h
    db 021h
    dw target_RETN_L
    db 000h
    db 022h,001h,081h,003h
    db 031h,000h,081h,003h
    db 05Bh,0EDh,045h
target_RETN_L:
    db 03Eh,0A5h
    db 032h
    dw result
    db 000h
    db 040h,0C3h
    dw arrive_RETN_L
arrive_RETN_L:
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; RETN_L_SP
    db 0EDh
    db 073h
    dw snap_spl
    db 000h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check10
check10:
    db 03Ah
    dw result
    db 0FEh,0A5h,0C2h
    dw fail_RETN_L_PC
    db 03Ah
    dw snap_spl
    db 0FEh,004h,0C2h
    dw fail_RETN_L_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,081h,0C2h
    dw fail_RETN_L_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_RETN_L_SP2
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
fail_RETI_S_PC:
    db 0FBh
    db 011h
    dw msg_RETI_S_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_S_SP0:
    db 0FBh
    db 011h
    dw msg_RETI_S_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_S_SP1:
    db 0FBh
    db 011h
    dw msg_RETI_S_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_S_SP2:
    db 0FBh
    db 011h
    dw msg_RETI_S_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_L_PC:
    db 0FBh
    db 011h
    dw msg_RETI_L_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_L_SP0:
    db 0FBh
    db 011h
    dw msg_RETI_L_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_L_SP1:
    db 0FBh
    db 011h
    dw msg_RETI_L_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_L_SP2:
    db 0FBh
    db 011h
    dw msg_RETI_L_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_S_PC:
    db 0FBh
    db 011h
    dw msg_RETN_S_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_S_SP0:
    db 0FBh
    db 011h
    dw msg_RETN_S_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_S_SP1:
    db 0FBh
    db 011h
    dw msg_RETN_S_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_S_SP2:
    db 0FBh
    db 011h
    dw msg_RETN_S_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_L_PC:
    db 0FBh
    db 011h
    dw msg_RETN_L_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_L_SP0:
    db 0FBh
    db 011h
    dw msg_RETN_L_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_L_SP1:
    db 0FBh
    db 011h
    dw msg_RETN_L_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_L_SP2:
    db 0FBh
    db 011h
    dw msg_RETN_L_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,038h,052h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,038h,052h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK3:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,033h,00Dh,00Ah,024h
msg_ALIAS3:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,033h,00Dh,00Ah,024h
msg_RETI_S_PC:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETI_S_SP0:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETI_S_SP1:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETI_S_SP2:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,05Fh,053h,050h,032h,00Dh,00Ah,024h
msg_RETI_L_PC:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,04Ch,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETI_L_SP0:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,04Ch,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETI_L_SP1:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,04Ch,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETI_L_SP2:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,04Ch,05Fh,053h,050h,032h,00Dh,00Ah,024h
msg_RETN_S_PC:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETN_S_SP0:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETN_S_SP1:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETN_S_SP2:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,05Fh,053h,050h,032h,00Dh,00Ah,024h
msg_RETN_L_PC:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,04Ch,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETN_L_SP0:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,04Ch,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETN_L_SP1:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,04Ch,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETN_L_SP2:
    db 041h,044h,04Ch,032h,038h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,04Ch,05Fh,053h,050h,032h,00Dh,00Ah,024h
saved_spl:
    db 000h,000h,000h
snap_spl:
    db 000h,000h,000h
result:
    db 000h
probe:
    db 000h
