org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; LEA_BC_IX
    db 03Eh,074h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,002h,001h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,074h,0C2h
    dw fail_LEA_BC_IX
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; LEA_DE_IX
    db 03Eh,074h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,012h,001h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,074h,0C2h
    dw fail_LEA_DE_IX
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; LEA_HL_IX
    db 03Eh,074h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,022h,001h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,074h,0C2h
    dw fail_LEA_HL_IX
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; LEA_IX_IX
    db 03Eh,074h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,032h,001h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,074h,0C2h
    dw fail_LEA_IX_IX
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; LEA_IY_IX
    db 03Eh,074h
    db 032h,000h,000h,002h
    db 03Eh,098h
    db 032h,000h,000h,001h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0EDh,055h,001h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,074h,0C2h
    dw fail_LEA_IY_IX
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; LEA_BC_IY
    db 03Eh,074h
    db 032h,0FFh,0FFh,002h
    db 03Eh,098h
    db 032h,0FFh,0FFh,003h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,003h,0FFh
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,074h,0C2h
    dw fail_LEA_BC_IY
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; LEA_DE_IY
    db 03Eh,074h
    db 032h,0FFh,0FFh,002h
    db 03Eh,098h
    db 032h,0FFh,0FFh,003h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,013h,0FFh
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,074h,0C2h
    dw fail_LEA_DE_IY
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; LEA_HL_IY
    db 03Eh,074h
    db 032h,0FFh,0FFh,002h
    db 03Eh,098h
    db 032h,0FFh,0FFh,003h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,023h,0FFh
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,074h,0C2h
    dw fail_LEA_HL_IY
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; LEA_IX_IY
    db 03Eh,074h
    db 032h,0FFh,0FFh,002h
    db 03Eh,098h
    db 032h,0FFh,0FFh,003h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,054h,0FFh
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,074h,0C2h
    dw fail_LEA_IX_IY
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; LEA_IY_IY
    db 03Eh,074h
    db 032h,0FFh,0FFh,002h
    db 03Eh,098h
    db 032h,0FFh,0FFh,003h
    db 0FDh,021h,000h,000h,003h
    db 0EDh,033h,0FFh
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,074h,0C2h
    dw fail_LEA_IY_IY
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_BC_IX:
    db 0FBh
    db 011h
    dw msg_LEA_BC_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_DE_IX:
    db 0FBh
    db 011h
    dw msg_LEA_DE_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_HL_IX:
    db 0FBh
    db 011h
    dw msg_LEA_HL_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_IX_IX:
    db 0FBh
    db 011h
    dw msg_LEA_IX_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_IY_IX:
    db 0FBh
    db 011h
    dw msg_LEA_IY_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_BC_IY:
    db 0FBh
    db 011h
    dw msg_LEA_BC_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_DE_IY:
    db 0FBh
    db 011h
    dw msg_LEA_DE_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_HL_IY:
    db 0FBh
    db 011h
    dw msg_LEA_HL_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_IX_IY:
    db 0FBh
    db 011h
    dw msg_LEA_IX_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LEA_IY_IY:
    db 0FBh
    db 011h
    dw msg_LEA_IY_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,038h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,038h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_LEA_BC_IX:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,042h,043h,05Fh,049h,058h,00Dh,00Ah,024h
msg_LEA_DE_IX:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,044h,045h,05Fh,049h,058h,00Dh,00Ah,024h
msg_LEA_HL_IX:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,048h,04Ch,05Fh,049h,058h,00Dh,00Ah,024h
msg_LEA_IX_IX:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,049h,058h,05Fh,049h,058h,00Dh,00Ah,024h
msg_LEA_IY_IX:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,049h,059h,05Fh,049h,058h,00Dh,00Ah,024h
msg_LEA_BC_IY:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,042h,043h,05Fh,049h,059h,00Dh,00Ah,024h
msg_LEA_DE_IY:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,044h,045h,05Fh,049h,059h,00Dh,00Ah,024h
msg_LEA_HL_IY:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,048h,04Ch,05Fh,049h,059h,00Dh,00Ah,024h
msg_LEA_IX_IY:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,049h,058h,05Fh,049h,059h,00Dh,00Ah,024h
msg_LEA_IY_IY:
    db 041h,044h,04Ch,031h,038h,020h,046h,041h,049h,04Ch,020h,04Ch,045h,041h,05Fh,049h,059h,05Fh,049h,059h,00Dh,00Ah,024h
