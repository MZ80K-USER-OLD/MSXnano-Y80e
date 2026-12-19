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
        db 03Eh,0FFh,05Bh,032h,001h,080h,001h
        db 03Eh,0EDh,05Bh,032h,002h,080h,001h
        db 03Eh,06Dh,05Bh,032h,003h,080h,001h
        db 03Eh,03Eh,05Bh,032h,004h,080h,001h
        db 03Eh,000h,05Bh,032h,005h,080h,001h
        db 03Eh,0EDh,05Bh,032h,006h,080h,001h
        db 03Eh,06Eh,05Bh,032h,007h,080h,001h
        db 03Eh,047h,05Bh,032h,008h,080h,001h
        db 03Eh,0AFh,05Bh,032h,009h,080h,001h
        db 03Eh,0EDh,05Bh,032h,00Ah,080h,001h
        db 03Eh,06Dh,05Bh,032h,00Bh,080h,001h
        db 03Eh,03Eh,05Bh,032h,00Ch,080h,001h
        db 03Eh,0FFh,05Bh,032h,00Dh,080h,001h
        db 03Eh,0EDh,05Bh,032h,00Eh,080h,001h
        db 03Eh,06Eh,05Bh,032h,00Fh,080h,001h
        db 03Eh,0B7h,05Bh,032h,010h,080h,001h
        db 03Eh,020h,05Bh,032h,011h,080h,001h
        db 03Eh,008h,05Bh,032h,012h,080h,001h
        db 03Eh,078h,05Bh,032h,013h,080h,001h
        db 03Eh,0FEh,05Bh,032h,014h,080h,001h
        db 03Eh,0FFh,05Bh,032h,015h,080h,001h
        db 03Eh,020h,05Bh,032h,016h,080h,001h
        db 03Eh,003h,05Bh,032h,017h,080h,001h
        db 03Eh,03Eh,05Bh,032h,018h,080h,001h
        db 03Eh,05Ah,05Bh,032h,019h,080h,001h
        db 03Eh,001h,05Bh,032h,01Ah,080h,001h
        db 03Eh,001h,05Bh,032h,01Bh,080h,001h
        db 03Eh,0AFh,05Bh,032h,01Ch,080h,001h
        db 03Eh,05Bh,05Bh,032h,01Dh,080h,001h
        db 03Eh,0C3h,05Bh,032h,01Eh,080h,001h
        db 03Eh,00Eh,05Bh,032h,01Fh,080h,001h
        db 03Eh,001h,05Bh,032h,020h,080h,001h
        db 03Eh,000h,05Bh,032h,021h,080h,001h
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
        db 041h,044h,04Ch,030h,035h,03Ah,020h,04Dh,042h,020h,063h,068h,061h,06Eh,067h,065h,020h,061h,06Eh,064h,020h,072h,065h,073h,074h,06Fh,072h,065h,02Eh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
        db 041h,044h,04Ch,030h,035h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
        db 041h,044h,04Ch,030h,035h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
