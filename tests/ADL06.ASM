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
        db 03Eh,03Eh,05Bh,032h,0FEh,0FFh,001h
        db 03Eh,05Ah,05Bh,032h,0FFh,0FFh,001h
        db 03Eh,05Bh,05Bh,032h,000h,000h,002h
        db 03Eh,0C3h,05Bh,032h,001h,000h,002h
        db 03Eh,00Eh,05Bh,032h,002h,000h,002h
        db 03Eh,001h,05Bh,032h,003h,000h,002h
        db 03Eh,000h,05Bh,032h,004h,000h,002h
        db 05Bh,0C3h,0FEh,0FFh,001h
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
        db 041h,044h,04Ch,030h,036h,03Ah,020h,050h,043h,020h,036h,034h,04Bh,020h,062h,06Fh,075h,06Eh,064h,061h,072h,079h,02Eh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
        db 041h,044h,04Ch,030h,036h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
        db 041h,044h,04Ch,030h,036h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
