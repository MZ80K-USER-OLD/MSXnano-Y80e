org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; HL_ADD_BC
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 021h,000h,0FFh,001h
    db 001h,000h,002h,001h
    db 009h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,057h,0C2h
    dw fail_HL_ADD_BC
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; HL_ADD_DE
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 021h,000h,0FFh,001h
    db 011h,000h,002h,001h
    db 019h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,057h,0C2h
    dw fail_HL_ADD_DE
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; IX_ADD_BC
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 0DDh,021h,000h,0FFh,001h
    db 001h,000h,002h,001h
    db 0DDh
    db 009h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,057h,0C2h
    dw fail_IX_ADD_BC
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; IX_ADD_DE
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 0DDh,021h,000h,0FFh,001h
    db 011h,000h,002h,001h
    db 0DDh
    db 019h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,057h,0C2h
    dw fail_IX_ADD_DE
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; IY_ADD_BC
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 0FDh,021h,000h,0FFh,001h
    db 001h,000h,002h,001h
    db 0FDh
    db 009h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,057h,0C2h
    dw fail_IY_ADD_BC
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; IY_ADD_DE
    db 03Eh,057h
    db 032h,000h,001h,003h
    db 03Eh,092h
    db 032h,000h,001h,001h
    db 03Eh,093h
    db 032h,000h,001h,002h
    db 0FDh,021h,000h,0FFh,001h
    db 011h,000h,002h,001h
    db 0FDh
    db 019h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,057h,0C2h
    dw fail_IY_ADD_DE
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; ADC
    db 03Eh,068h
    db 032h,000h,000h,002h
    db 03Eh,099h
    db 032h,000h,000h,001h
    db 021h,0FFh,0FFh,001h
    db 001h,000h,000h,000h
    db 037h,0EDh,04Ah
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,068h,0C2h
    dw fail_ADC
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; SBC
    db 03Eh,068h
    db 032h,0FFh,0FFh,001h
    db 03Eh,099h
    db 032h,0FFh,0FFh,002h
    db 021h,000h,000h,002h
    db 001h,000h,000h,000h
    db 037h,0EDh,042h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,068h,0C2h
    dw fail_SBC
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_ADD_BC:
    db 0FBh
    db 011h
    dw msg_HL_ADD_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_ADD_DE:
    db 0FBh
    db 011h
    dw msg_HL_ADD_DE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ADD_BC:
    db 0FBh
    db 011h
    dw msg_IX_ADD_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ADD_DE:
    db 0FBh
    db 011h
    dw msg_IX_ADD_DE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ADD_BC:
    db 0FBh
    db 011h
    dw msg_IY_ADD_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ADD_DE:
    db 0FBh
    db 011h
    dw msg_IY_ADD_DE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ADC:
    db 0FBh
    db 011h
    dw msg_ADC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SBC:
    db 0FBh
    db 011h
    dw msg_SBC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,031h,041h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,031h,041h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_ADD_BC:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,044h,044h,05Fh,042h,043h,00Dh,00Ah,024h
msg_HL_ADD_DE:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,044h,044h,05Fh,044h,045h,00Dh,00Ah,024h
msg_IX_ADD_BC:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,044h,044h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IX_ADD_DE:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,044h,044h,05Fh,044h,045h,00Dh,00Ah,024h
msg_IY_ADD_BC:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,044h,044h,05Fh,042h,043h,00Dh,00Ah,024h
msg_IY_ADD_DE:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,044h,044h,05Fh,044h,045h,00Dh,00Ah,024h
msg_ADC:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,041h,044h,043h,00Dh,00Ah,024h
msg_SBC:
    db 041h,044h,04Ch,031h,031h,041h,020h,046h,041h,049h,04Ch,020h,053h,042h,043h,00Dh,00Ah,024h
