org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0F3h,05Bh,0C3h
    dw long0
    db 000h
long0:
    db 03Eh,05Ah,032h,000h,080h,001h,021h,000h,080h,001h,03Eh,0A5h,07Eh,040h,0C3h
    dw check0
check0:
    db 0FBh,0FEh,05Ah
    db 0C2h
    dw fail
    db 0F3h,05Bh,0C3h
    dw write0
    db 000h
write0:
    db 021h,000h,080h,001h,03Eh,069h,077h,03Eh,096h,03Ah,000h,080h,001h,040h,0C3h
    dw checkw0
checkw0:
    db 0FBh,0FEh,069h
    db 0C2h
    dw fail
    db 0F3h,05Bh,0C3h
    dw long1
    db 000h
long1:
    db 03Eh,05Ah,032h,001h,080h,001h,001h,001h,080h,001h,03Eh,0A5h,00Ah,040h,0C3h
    dw check1
check1:
    db 0FBh,0FEh,05Ah
    db 0C2h
    dw fail
    db 0F3h,05Bh,0C3h
    dw write1
    db 000h
write1:
    db 001h,001h,080h,001h,03Eh,069h,002h,03Eh,096h,03Ah,001h,080h,001h,040h,0C3h
    dw checkw1
checkw1:
    db 0FBh,0FEh,069h
    db 0C2h
    dw fail
    db 0F3h,05Bh,0C3h
    dw long2
    db 000h
long2:
    db 03Eh,05Ah,032h,002h,080h,001h,011h,002h,080h,001h,03Eh,0A5h,01Ah,040h,0C3h
    dw check2
check2:
    db 0FBh,0FEh,05Ah
    db 0C2h
    dw fail
    db 0F3h,05Bh,0C3h
    dw write2
    db 000h
write2:
    db 011h,002h,080h,001h,03Eh,069h,012h,03Eh,096h,03Ah,002h,080h,001h,040h,0C3h
    dw checkw2
checkw2:
    db 0FBh,0FEh,069h
    db 0C2h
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
    db 041h,044h,04Ch,030h,038h,042h,03Ah,020h,048h,04Ch,02Fh,042h,043h,02Fh,044h,045h,020h,069h,06Eh,064h,069h,072h,065h,063h,074h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,030h,038h,042h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
failmsg:
    db 041h,044h,04Ch,030h,038h,042h,020h,046h,041h,049h,04Ch,00Dh,00Ah,024h
