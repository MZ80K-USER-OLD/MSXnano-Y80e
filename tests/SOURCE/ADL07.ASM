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
        db 040h,03Ah,0FFh,0FFh,047h
        db 03Eh,05Ah,05Bh,032h,0FFh,0FFh,001h
        db 05Bh,03Ah,0FFh,0FFh,001h
        db 0FEh,05Ah,020h,009h,040h,03Ah,0FFh,0FFh,0B8h,020h,002h,03Eh,05Ah,018h,001h,0AFh
        db 05Bh,0C3h,00Eh,001h,000h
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
        db 041h,044h,04Ch,030h,037h,03Ah,020h,046h,046h,046h,046h,020h,073h,06Ch,06Fh,074h,020h,069h,073h,06Fh,06Ch,061h,074h,069h,06Fh,06Eh,02Eh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
        db 041h,044h,04Ch,030h,037h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
        db 041h,044h,04Ch,030h,037h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
