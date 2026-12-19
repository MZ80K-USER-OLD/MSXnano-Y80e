org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; CALL_RET
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,0CDh
    db 032h,004h,080h,001h
    db 03Eh,000h
    db 032h,005h,080h,001h
    db 03Eh,080h
    db 032h,006h,080h,001h
    db 03Eh,002h
    db 032h,007h,080h,001h
    db 03Eh,040h
    db 032h,008h,080h,001h
    db 03Eh,0C3h
    db 032h,009h,080h,001h
    db 03Eh
    db LOW ok_call
    db 032h,00Ah,080h,001h
    db 03Eh
    db HIGH ok_call
    db 032h,00Bh,080h,001h
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,06Dh
    db 032h,001h,080h,002h
    db 03Eh,0C9h
    db 032h,002h,080h,002h
    db 0C3h,000h,080h,001h
ok_call:
    db 0FEh,06Dh,0C2h
    dw fail_CALL_RET
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; RETADDR_0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,008h,0C2h
    dw fail_RETADDR_0
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; RETADDR_1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,080h,0C2h
    dw fail_RETADDR_1
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; RETADDR_2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,001h,0C2h
    dw fail_RETADDR_2
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CALL_RET:
    db 0FBh
    db 011h
    dw msg_CALL_RET
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETADDR_0:
    db 0FBh
    db 011h
    dw msg_RETADDR_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETADDR_1:
    db 0FBh
    db 011h
    dw msg_RETADDR_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RETADDR_2:
    db 0FBh
    db 011h
    dw msg_RETADDR_2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,036h,043h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,036h,043h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_CALL_RET:
    db 041h,044h,04Ch,031h,036h,043h,020h,046h,041h,049h,04Ch,020h,043h,041h,04Ch,04Ch,05Fh,052h,045h,054h,00Dh,00Ah,024h
msg_RETADDR_0:
    db 041h,044h,04Ch,031h,036h,043h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,041h,044h,044h,052h,05Fh,030h,00Dh,00Ah,024h
msg_RETADDR_1:
    db 041h,044h,04Ch,031h,036h,043h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,041h,044h,044h,052h,05Fh,031h,00Dh,00Ah,024h
msg_RETADDR_2:
    db 041h,044h,04Ch,031h,036h,043h,020h,046h,041h,049h,04Ch,020h,052h,045h,054h,041h,044h,044h,052h,05Fh,032h,00Dh,00Ah,024h
