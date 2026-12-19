        org 0100h
        db 011h
        dw startmsg
        db 00Eh,009h,0CDh,005h,000h
        db 0F3h
        db 05Bh
        db 0C3h
        dw longcode
        db 000h
returnstub:
        db 040h
        db 0C3h
        dw shortcode
longcode:
        db 03Eh,03Eh,05Bh,032h,000h,080h,001h
        db 03Eh,05Ah,05Bh,032h,001h,080h,001h
        db 03Eh,05Bh,05Bh,032h,002h,080h,001h
        db 03Eh,0C3h,05Bh,032h,003h,080h,001h
        db 03Eh,00Eh,05Bh,032h,004h,080h,001h
        db 03Eh,001h,05Bh,032h,005h,080h,001h
        db 03Eh,000h,05Bh,032h,006h,080h,001h
        db 05Bh,03Ah,000h,080h,001h
        db 0FEh,03Eh,028h,007h,03Eh,000h
        db 05Bh,0C3h,00Eh,001h,000h
        db 05Bh,0C3h,000h,080h,001h
shortcode:
        db 0FBh,0FEh,05Ah,0C2h
        dw fail
        db 011h
        dw passmsg
        db 00Eh,009h,0CDh,005h,000h
        db 0C9h
fail:
        db 011h
        dw failmsg
        db 00Eh,009h,0CDh,005h,000h
        db 0C9h
startmsg:
        db 041h,044h,04Ch,030h,034h,03Ah,020h,070h,072h,069h,076h,061h,074h,065h,020h,052h,041h,04Dh,020h,077h,072h,069h,074h,065h,02Fh,072h,065h,061h,064h,02Fh,065h,078h,065h,063h,075h,074h,065h,02Eh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
        db 041h,044h,04Ch,030h,034h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
        db 041h,044h,04Ch,030h,034h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
