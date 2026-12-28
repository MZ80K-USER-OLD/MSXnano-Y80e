org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 021h,000h,000h,039h,022h
    dw saved_sps
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; SAVE_SPL
    db 0EDh,07Eh
    db 0EDh
    db 073h
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw check1
check1:
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; PREFLIGHT
    db 03Eh,035h
    db 032h
    dw scratch
    db 000h
    db 03Eh,079h
    db 032h
    dw scratch
    db 001h
    db 03Ah
    dw scratch
    db 001h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,079h,0C2h
    dw fail_BANK1
    db 03Ah
    dw scratch
    db 0FEh,035h,0C2h
    dw fail_ALIAS
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; BANK2_PREFLIGHT
    db 03Eh,093h
    db 032h
    dw scratch
    db 002h
    db 03Ah
    dw scratch
    db 002h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,093h,0C2h
    dw fail_BANK2
    db 03Ah
    dw scratch
    db 0FEh,035h,0C2h
    dw fail_BANK2_ALIAS
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; RETI
    db 021h
    dw stub_RETI
    db 000h
    db 011h
    dw stub_RETI
    db 001h
    db 001h,006h,000h,000h
    db 0EDh,0B0h
    db 03Eh,06Ah
    db 032h
    dw stub_RETI+1
    db 001h
    db 03Ah
    dw stub_RETI+1
    db 001h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,06Ah,0C2h
    dw fail_RETI_COPY
    db 03Ah
    dw stub_RETI+1
    db 0FEh,0E1h,0C2h
    dw fail_RETI_STUB_ALIAS
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; RETI_FRAME
    db 021h
    dw stub_RETI
    db 001h
    db 022h,0FFh,0FFh,001h
    db 031h,0FFh,0FFh,001h
    db 0EDh,04Dh
stub_RETI:
    db 03Eh,0E1h,040h,0C3h
    dw arrive_RETI
arrive_RETI:
    db 032h
    dw marker
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; RETI_SNAPSHOT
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
    dw marker
    db 0FEh,06Ah,0C2h
    dw fail_RETI_PC
    db 03Ah
    dw snap_spl
    db 0FEh,002h,0C2h
    dw fail_RETI_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,000h,0C2h
    dw fail_RETI_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,002h,0C2h
    dw fail_RETI_SP2
    db 021h,000h,000h,039h,0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_RETI_SPS
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; RETN
    db 021h
    dw stub_RETN
    db 000h
    db 011h
    dw stub_RETN
    db 002h
    db 001h,006h,000h,000h
    db 0EDh,0B0h
    db 03Eh,06Ah
    db 032h
    dw stub_RETN+1
    db 002h
    db 03Ah
    dw stub_RETN+1
    db 002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,06Ah,0C2h
    dw fail_RETN_COPY
    db 03Ah
    dw stub_RETN+1
    db 0FEh,0E1h,0C2h
    dw fail_RETN_STUB_ALIAS
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; RETN_FRAME
    db 021h
    dw stub_RETN
    db 002h
    db 022h,0FEh,0FFh,002h
    db 031h,0FEh,0FFh,002h
    db 0EDh,045h
stub_RETN:
    db 03Eh,0E1h,040h,0C3h
    dw arrive_RETN
arrive_RETN:
    db 032h
    dw marker
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; RETN_SNAPSHOT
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
    db 03Ah
    dw marker
    db 0FEh,06Ah,0C2h
    dw fail_RETN_PC
    db 03Ah
    dw snap_spl
    db 0FEh,001h,0C2h
    dw fail_RETN_SP0
    db 03Ah
    dw snap_spl+1
    db 0FEh,000h,0C2h
    dw fail_RETN_SP1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_RETN_SP2
    db 021h,000h,000h,039h,0EDh,05Bh
    dw saved_sps
    db 0B7h,0EDh,052h
    db 0C2h
    dw fail_RETN_SPS
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BANK1:
    db 0FBh
    db 011h
    dw msg_BANK1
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
fail_BANK2:
    db 0FBh
    db 011h
    dw msg_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BANK2_ALIAS:
    db 0FBh
    db 011h
    dw msg_BANK2_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_COPY:
    db 0FBh
    db 011h
    dw msg_RETI_COPY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_STUB_ALIAS:
    db 0FBh
    db 011h
    dw msg_RETI_STUB_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_PC:
    db 0FBh
    db 011h
    dw msg_RETI_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_SP0:
    db 0FBh
    db 011h
    dw msg_RETI_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_SP1:
    db 0FBh
    db 011h
    dw msg_RETI_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_SP2:
    db 0FBh
    db 011h
    dw msg_RETI_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETI_SPS:
    db 0FBh
    db 011h
    dw msg_RETI_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_COPY:
    db 0FBh
    db 011h
    dw msg_RETN_COPY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_STUB_ALIAS:
    db 0FBh
    db 011h
    dw msg_RETN_STUB_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_PC:
    db 0FBh
    db 011h
    dw msg_RETN_PC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_SP0:
    db 0FBh
    db 011h
    dw msg_RETN_SP0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_SP1:
    db 0FBh
    db 011h
    dw msg_RETN_SP1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_SP2:
    db 0FBh
    db 011h
    dw msg_RETN_SP2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETN_SPS:
    db 0FBh
    db 011h
    dw msg_RETN_SPS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,036h,052h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,036h,052h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK1:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,031h,00Dh,00Ah,024h
msg_ALIAS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_BANK2:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_BANK2_ALIAS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,032h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_RETI_COPY:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,043h,04Fh,050h,059h,00Dh,00Ah,024h
msg_RETI_STUB_ALIAS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,054h,055h,042h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_RETI_PC:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETI_SP0:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETI_SP1:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETI_SP2:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,050h,032h,00Dh,00Ah,024h
msg_RETI_SPS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,049h,05Fh,053h,050h,053h,00Dh,00Ah,024h
msg_RETN_COPY:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,043h,04Fh,050h,059h,00Dh,00Ah,024h
msg_RETN_STUB_ALIAS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,054h,055h,042h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_RETN_PC:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,050h,043h,00Dh,00Ah,024h
msg_RETN_SP0:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,050h,030h,00Dh,00Ah,024h
msg_RETN_SP1:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,050h,031h,00Dh,00Ah,024h
msg_RETN_SP2:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,050h,032h,00Dh,00Ah,024h
msg_RETN_SPS:
    db 041h,044h,04Ch,032h,036h,052h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,04Eh,05Fh,053h,050h,053h,00Dh,00Ah,024h
scratch:
    db 000h
marker:
    db 000h
saved_sps:
    db 000h,000h
saved_spl:
    db 000h,000h,000h
snap_spl:
    db 000h,000h,000h
