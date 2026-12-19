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
        db 03Eh,05Ah,05Bh,032h,000h,080h,001h
        db 05Bh,021h,000h,080h,001h,05Bh,07Eh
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
        db 041h,044h,04Ch,030h,038h,03Ah,020h,032h,034h,02Dh,062h,069h,074h,020h,048h,04Ch,020h,069h,06Dh,06Dh,065h,064h,069h,061h,074h,065h,020h,061h,06Eh,064h,020h,069h,06Eh,064h,069h,072h,065h,063h,074h,020h,072h,065h,061h,064h,02Eh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
        db 041h,044h,04Ch,030h,038h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
        db 041h,044h,04Ch,030h,038h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
