org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; CALL_CC_RET_CC
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,0AFh
    db 032h,004h,080h,001h
    db 03Eh,0CCh
    db 032h,005h,080h,001h
    db 03Eh,000h
    db 032h,006h,080h,001h
    db 03Eh,080h
    db 032h,007h,080h,001h
    db 03Eh,002h
    db 032h,008h,080h,001h
    db 03Eh,0C4h
    db 032h,009h,080h,001h
    db 03Eh,020h
    db 032h,00Ah,080h,001h
    db 03Eh,080h
    db 032h,00Bh,080h,001h
    db 03Eh,002h
    db 032h,00Ch,080h,001h
    db 03Eh,0C0h
    db 032h,000h,080h,002h
    db 03Eh,03Eh
    db 032h,001h,080h,002h
    db 03Eh,065h
    db 032h,002h,080h,002h
    db 03Eh,0C8h
    db 032h,003h,080h,002h
    db 03Eh,03Eh
    db 032h,020h,080h,002h
    db 03Eh,000h
    db 032h,021h,080h,002h
    db 03Eh,0C9h
    db 032h,022h,080h,002h
    db 03Eh,040h
    db 032h,00Dh,080h,001h
    db 03Eh,0C3h
    db 032h,00Eh,080h,001h
    db 03Eh
    db LOW ok_cc
    db 032h,00Fh,080h,001h
    db 03Eh
    db HIGH ok_cc
    db 032h,010h,080h,001h
    db 0C3h,000h,080h,001h
ok_cc:
    db 0FEh,065h,0C2h
    dw fail_CALL_CC_RET_CC
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CALL_CC_RET_CC:
    db 0FBh
    db 011h
    dw msg_CALL_CC_RET_CC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,036h,046h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,036h,046h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_CALL_CC_RET_CC:
    db 041h,044h,04Ch,031h,036h,046h,020h,046h,041h,049h,04Ch,020h,043h,041h,04Ch,04Ch,05Fh,043h,043h,05Fh,052h,045h,054h,05Fh,043h,043h,00Dh,00Ah,024h
