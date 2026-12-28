org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0C3h
    dw setup
isr:
    db 0F3h,0F5h,0DBh,099h
    db 03Eh,0A5h
    db 032h
    dw marker
    db 000h
    db 0F1h
    db 0EDh,04Dh
isr_end:
worker:
    db 0FBh,000h
poll:
    db 0EDh,0B0h
    db 03Ah
    dw marker
    db 000h
    db 0B7h
    db 0C2h
    dw worker_done
    db 003h
worker_done:
    db 0F3h
    db 0C3h
    dw cleanup
    db 000h
worker_end:
setup:
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; PREFLIGHT_BANK1
    db 03Eh,037h
    db 032h
    dw probe
    db 000h
    db 03Eh,081h
    db 032h
    dw probe
    db 001h
    db 03Ah
    dw probe
    db 001h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,081h,0C2h
    dw fail_BANK1
    db 03Ah
    dw probe
    db 0FEh,037h,0C2h
    dw fail_ALIAS1
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; PREFLIGHT_BANK2
    db 03Eh,037h
    db 032h
    dw probe
    db 000h
    db 03Eh,082h
    db 032h
    dw probe
    db 002h
    db 03Ah
    dw probe
    db 002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,082h,0C2h
    dw fail_BANK2
    db 03Ah
    dw probe
    db 0FEh,037h,0C2h
    dw fail_ALIAS2
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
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
    dw check3
check3:
    db 0FEh,083h,0C2h
    dw fail_BANK3
    db 03Ah
    dw probe
    db 0FEh,037h,0C2h
    dw fail_ALIAS3
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; PREFLIGHT_BANK4
    db 03Eh,037h
    db 032h
    dw probe
    db 000h
    db 03Eh,084h
    db 032h
    dw probe
    db 004h
    db 03Ah
    dw probe
    db 004h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,084h,0C2h
    dw fail_BANK4
    db 03Ah
    dw probe
    db 0FEh,037h,0C2h
    dw fail_ALIAS4
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; SAVE
    db 0EDh,07Eh
    db 0EDh
    db 073h
    dw saved_spl
    db 000h
    db 0EDh,0D7h
    db 022h
    dw saved_i
    db 000h
    db 03Eh,000h
    db 032h
    dw marker
    db 000h
    db 021h
    dw isr
    db 000h
    db 011h,002h,002h,002h
    db 001h,00Dh,000h,000h
    db 0EDh,0B0h
    db 021h
    dw worker
    db 000h
    db 011h,01Dh,001h,003h
    db 001h,012h,000h,000h
    db 0EDh,0B0h
    db 03Eh,002h
    db 032h,000h,080h,001h
    db 021h,000h,080h,001h
    db 011h,001h,080h,001h
    db 001h,001h,001h,000h
    db 0EDh,0B0h
    db 021h,080h,001h,000h
    db 0EDh,0C7h
    db 031h,000h,080h,003h
    db 0EDh,05Eh
    db 0DBh,099h
    db 03Eh,05Ch
    db 032h,000h,000h,002h
    db 03Eh,096h
    db 032h,0FFh,0FFh,002h
    db 03Eh,000h
    db 032h,000h,000h,004h
    db 03Eh,000h
    db 032h,0FFh,0FFh,004h
    db 021h,000h,000h,002h
    db 011h,000h,000h,004h
    db 001h,000h,000h,001h
    db 0C3h
    dw worker
    db 003h
cleanup:
    db 0F3h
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
    db 03Ah,000h,000h,004h
    db 032h
    dw copied
    db 000h
    db 03Ah,0FFh,0FFh,004h
    db 032h
    dw copied+1
    db 000h
    db 0EDh,07Eh,0EDh,056h
    db 02Ah
    dw saved_i
    db 000h
    db 0EDh,0C7h
    db 0EDh
    db 07Bh
    dw saved_spl
    db 000h
    db 040h,0C3h
    dw checks
checks:
    db 03Ah
    dw marker
    db 0FEh,0A5h,0C2h
    dw fail_NO_IRQ
    db 03Ah
    dw snap_spl
    db 0FEh,000h,0C2h
    dw fail_SPL0
    db 03Ah
    dw snap_spl+1
    db 0FEh,080h,0C2h
    dw fail_SPL1
    db 03Ah
    dw snap_spl+2
    db 0FEh,003h,0C2h
    dw fail_SPL2
    db 03Ah
    dw frame+2
    db 0FEh,003h,0C2h
    dw fail_RETURN_BANK
    db 03Ah
    dw copied
    db 0FEh,05Ch,0C2h
    dw fail_LDIR_DATA0
    db 03Ah
    dw copied+1
    db 0FEh,096h,0C2h
    dw fail_LDIR_DATA1
    db 03Ah
    dw frame
    db 0FEh,01Fh,0C2h
    dw fail_NO_MID_IRQ0
    db 03Ah
    dw frame+1
    db 0FEh,001h,0C2h
    dw fail_NO_MID_IRQ1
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
fail_ALIAS1:
    db 0FBh
    db 011h
    dw msg_ALIAS1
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
fail_ALIAS2:
    db 0FBh
    db 011h
    dw msg_ALIAS2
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
fail_BANK4:
    db 0FBh
    db 011h
    dw msg_BANK4
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ALIAS4:
    db 0FBh
    db 011h
    dw msg_ALIAS4
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NO_IRQ:
    db 0FBh
    db 011h
    dw msg_NO_IRQ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SPL0:
    db 0FBh
    db 011h
    dw msg_SPL0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SPL1:
    db 0FBh
    db 011h
    dw msg_SPL1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SPL2:
    db 0FBh
    db 011h
    dw msg_SPL2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETURN_BANK:
    db 0FBh
    db 011h
    dw msg_RETURN_BANK
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_DATA0:
    db 0FBh
    db 011h
    dw msg_LDIR_DATA0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_DATA1:
    db 0FBh
    db 011h
    dw msg_LDIR_DATA1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NO_MID_IRQ0:
    db 0FBh
    db 011h
    dw msg_NO_MID_IRQ0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NO_MID_IRQ1:
    db 0FBh
    db 011h
    dw msg_NO_MID_IRQ1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,037h,042h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,037h,042h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK1:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,031h,00Dh,00Ah,024h
msg_ALIAS1:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,031h,00Dh,00Ah,024h
msg_BANK2:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_ALIAS2:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,032h,00Dh,00Ah,024h
msg_BANK3:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,033h,00Dh,00Ah,024h
msg_ALIAS3:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,033h,00Dh,00Ah,024h
msg_BANK4:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,034h,00Dh,00Ah,024h
msg_ALIAS4:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,034h,00Dh,00Ah,024h
msg_NO_IRQ:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,04Eh,04Fh,05Fh,049h,052h,051h,00Dh,00Ah,024h
msg_SPL0:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,053h,050h,04Ch,030h,00Dh,00Ah,024h
msg_SPL1:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,053h,050h,04Ch,031h,00Dh,00Ah,024h
msg_SPL2:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,053h,050h,04Ch,032h,00Dh,00Ah,024h
msg_RETURN_BANK:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,055h,052h,04Eh,05Fh,042h,041h,04Eh,04Bh,00Dh,00Ah,024h
msg_LDIR_DATA0:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,044h,041h,054h,041h,030h,00Dh,00Ah,024h
msg_LDIR_DATA1:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,044h,041h,054h,041h,031h,00Dh,00Ah,024h
msg_NO_MID_IRQ0:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,04Eh,04Fh,05Fh,04Dh,049h,044h,05Fh,049h,052h,051h,030h,00Dh,00Ah,024h
msg_NO_MID_IRQ1:
    db 041h,044h,04Ch,032h,037h,042h,020h,046h,041h,049h,04Ch,020h,04Eh,04Fh,05Fh,04Dh,049h,044h,05Fh,049h,052h,051h,031h,00Dh,00Ah,024h
marker:
    db 000h
saved_spl:
    db 000h,000h,000h
saved_i:
    db 000h,000h,000h
snap_spl:
    db 000h,000h,000h
frame:
    db 000h,000h,000h,000h
copied:
    db 000h,000h
probe:
    db 000h
