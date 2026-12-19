org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; JR_PLUS
    db 03Eh,018h
    db 032h,0FCh,0FFh,001h
    db 03Eh,002h
    db 032h,0FDh,0FFh,001h
    db 03Eh,03Eh
    db 032h,000h,000h,002h
    db 03Eh,06Ah
    db 032h,001h,000h,002h
    db 03Eh,040h
    db 032h,002h,000h,002h
    db 03Eh,0C3h
    db 032h,003h,000h,002h
    db 03Eh
    db LOW ok_JR_PLUS
    db 032h,004h,000h,002h
    db 03Eh
    db HIGH ok_JR_PLUS
    db 032h,005h,000h,002h
    db 0C3h,0FCh,0FFh,001h
ok_JR_PLUS:
    db 0FEh,06Ah,0C2h
    dw fail_JR_PLUS
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; JR_MINUS
    db 03Eh,018h
    db 032h,001h,000h,002h
    db 03Eh,0F8h
    db 032h,002h,000h,002h
    db 03Eh,03Eh
    db 032h,0FBh,0FFh,001h
    db 03Eh,06Ah
    db 032h,0FCh,0FFh,001h
    db 03Eh,040h
    db 032h,0FDh,0FFh,001h
    db 03Eh,0C3h
    db 032h,0FEh,0FFh,001h
    db 03Eh
    db LOW ok_JR_MINUS
    db 032h,0FFh,0FFh,001h
    db 03Eh
    db HIGH ok_JR_MINUS
    db 032h,000h,000h,002h
    db 0C3h,001h,000h,002h
ok_JR_MINUS:
    db 0FEh,06Ah,0C2h
    dw fail_JR_MINUS
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JR_PLUS:
    db 0FBh
    db 011h
    dw msg_JR_PLUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JR_MINUS:
    db 0FBh
    db 011h
    dw msg_JR_MINUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,036h,052h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,036h,052h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_JR_PLUS:
    db 041h,044h,04Ch,031h,036h,052h,020h,046h,041h,049h,04Ch,020h,04Ah,052h,05Fh,050h,04Ch,055h,053h,00Dh,00Ah,024h
msg_JR_MINUS:
    db 041h,044h,04Ch,031h,036h,052h,020h,046h,041h,049h,04Ch,020h,04Ah,052h,05Fh,04Dh,049h,04Eh,055h,053h,00Dh,00Ah,024h
