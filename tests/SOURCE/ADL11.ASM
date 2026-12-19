org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; BC_INC
    db 03Eh,06Dh
    db 032h,000h,000h,002h
    db 03Eh,093h
    db 032h,000h,000h,001h
    db 001h,0FFh,0FFh,001h
    db 003h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,06Dh,0C2h
    dw fail_BC_INC
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; BC_DEC
    db 03Eh,06Dh
    db 032h,0FFh,0FFh,001h
    db 03Eh,093h
    db 032h,0FFh,0FFh,002h
    db 001h,000h,000h,002h
    db 00Bh
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,06Dh,0C2h
    dw fail_BC_DEC
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; DE_INC
    db 03Eh,06Dh
    db 032h,000h,000h,002h
    db 03Eh,093h
    db 032h,000h,000h,001h
    db 011h,0FFh,0FFh,001h
    db 013h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,06Dh,0C2h
    dw fail_DE_INC
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; DE_DEC
    db 03Eh,06Dh
    db 032h,0FFh,0FFh,001h
    db 03Eh,093h
    db 032h,0FFh,0FFh,002h
    db 011h,000h,000h,002h
    db 01Bh
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,06Dh,0C2h
    dw fail_DE_DEC
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; HL_INC
    db 03Eh,06Dh
    db 032h,000h,000h,002h
    db 03Eh,093h
    db 032h,000h,000h,001h
    db 021h,0FFh,0FFh,001h
    db 023h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,06Dh,0C2h
    dw fail_HL_INC
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; HL_DEC
    db 03Eh,06Dh
    db 032h,0FFh,0FFh,001h
    db 03Eh,093h
    db 032h,0FFh,0FFh,002h
    db 021h,000h,000h,002h
    db 02Bh
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,06Dh,0C2h
    dw fail_HL_DEC
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; IX_INC
    db 03Eh,06Dh
    db 032h,000h,000h,002h
    db 03Eh,093h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh
    db 023h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,06Dh,0C2h
    dw fail_IX_INC
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; IX_DEC
    db 03Eh,06Dh
    db 032h,0FFh,0FFh,001h
    db 03Eh,093h
    db 032h,0FFh,0FFh,002h
    db 0DDh,021h,000h,000h,002h
    db 0DDh
    db 02Bh
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,06Dh,0C2h
    dw fail_IX_DEC
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; IY_INC
    db 03Eh,06Dh
    db 032h,000h,000h,002h
    db 03Eh,093h
    db 032h,000h,000h,001h
    db 0FDh,021h,0FFh,0FFh,001h
    db 0FDh
    db 023h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,06Dh,0C2h
    dw fail_IY_INC
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; IY_DEC
    db 03Eh,06Dh
    db 032h,0FFh,0FFh,001h
    db 03Eh,093h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,002h
    db 0FDh
    db 02Bh
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,06Dh,0C2h
    dw fail_IY_DEC
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_INC:
    db 0FBh
    db 011h
    dw msg_BC_INC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_DEC:
    db 0FBh
    db 011h
    dw msg_BC_DEC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_INC:
    db 0FBh
    db 011h
    dw msg_DE_INC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_DEC:
    db 0FBh
    db 011h
    dw msg_DE_DEC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_INC:
    db 0FBh
    db 011h
    dw msg_HL_INC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_DEC:
    db 0FBh
    db 011h
    dw msg_HL_DEC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_INC:
    db 0FBh
    db 011h
    dw msg_IX_INC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_DEC:
    db 0FBh
    db 011h
    dw msg_IX_DEC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_INC:
    db 0FBh
    db 011h
    dw msg_IY_INC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_DEC:
    db 0FBh
    db 011h
    dw msg_IY_DEC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,031h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,031h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BC_INC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_BC_DEC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_DE_INC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_DE_DEC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_HL_INC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_HL_DEC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_IX_INC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_IX_DEC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_IY_INC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_IY_DEC:
    db 041h,044h,04Ch,031h,031h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,043h,00Dh,00Ah,024h
