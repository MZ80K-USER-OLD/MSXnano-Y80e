org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; PEA_IX
    db 031h,002h,000h,004h
    db 03Eh,06Bh
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,065h,001h,0E1h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,06Bh,0C2h
    dw fail_PEA_IX
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; PEA_IY
    db 031h,002h,000h,004h
    db 03Eh,06Bh
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,066h,0FFh,0E1h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,06Bh,0C2h
    dw fail_PEA_IY
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PEA_IX:
    db 0FBh
    db 011h
    dw msg_PEA_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PEA_IY:
    db 0FBh
    db 011h
    dw msg_PEA_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,038h,050h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,038h,050h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_PEA_IX:
    db 041h,044h,04Ch,031h,038h,050h,020h,046h,041h,049h,04Ch,020h,050h,045h,041h,05Fh,049h,058h,00Dh,00Ah,024h
msg_PEA_IY:
    db 041h,044h,04Ch,031h,038h,050h,020h,046h,041h,049h,04Ch,020h,050h,045h,041h,05Fh,049h,059h,00Dh,00Ah,024h
