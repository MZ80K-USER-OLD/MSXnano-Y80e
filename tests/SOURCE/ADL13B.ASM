org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; HL_RLC
    db 03Eh,081h
    db 032h,080h,080h,002h
    db 021h,080h,080h,002h
    db 0CBh,006h
    db 03Eh,0A5h
    db 03Ah,080h,080h,002h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,003h,0C2h
    dw fail_HL_RLC
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; HL_SET3
    db 03Eh,000h
    db 032h,080h,080h,002h
    db 021h,080h,080h,002h
    db 0CBh,0DEh
    db 03Eh,0A5h
    db 03Ah,080h,080h,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,008h,0C2h
    dw fail_HL_SET3
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; HL_RES3
    db 03Eh,0FFh
    db 032h,080h,080h,002h
    db 021h,080h,080h,002h
    db 0CBh,09Eh
    db 03Eh,0A5h
    db 03Ah,080h,080h,002h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,0F7h,0C2h
    dw fail_HL_RES3
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; HL_BIT
    db 03Eh,008h
    db 032h,080h,080h,002h
    db 021h,080h,080h,002h
    db 0CBh,05Eh
    db 040h,0C3h
    dw bitcheckHL
bitcheckHL:
    db 0CAh
    dw fail_HL_BIT
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; IX_RLC
    db 03Eh,081h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,0CBh,001h,006h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,003h,0C2h
    dw fail_IX_RLC
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; IX_SET3
    db 03Eh,000h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,0CBh,001h,0DEh
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,008h,0C2h
    dw fail_IX_SET3
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; IX_RES3
    db 03Eh,0FFh
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,0CBh,001h,09Eh
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,0F7h,0C2h
    dw fail_IX_RES3
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; IX_BIT
    db 03Eh,008h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,0CBh,001h,05Eh
    db 040h,0C3h
    dw bitcheckIX
bitcheckIX:
    db 0CAh
    dw fail_IX_BIT
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; IY_RLC
    db 03Eh,081h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,0CBh,0FFh,006h
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,003h,0C2h
    dw fail_IY_RLC
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; IY_SET3
    db 03Eh,000h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,0CBh,0FFh,0DEh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,008h,0C2h
    dw fail_IY_SET3
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; IY_RES3
    db 03Eh,0FFh
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,0CBh,0FFh,09Eh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,0F7h,0C2h
    dw fail_IY_RES3
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; IY_BIT
    db 03Eh,008h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,0CBh,0FFh,05Eh
    db 040h,0C3h
    dw bitcheckIY
bitcheckIY:
    db 0CAh
    dw fail_IY_BIT
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_RLC:
    db 0FBh
    db 011h
    dw msg_HL_RLC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_SET3:
    db 0FBh
    db 011h
    dw msg_HL_SET3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_RES3:
    db 0FBh
    db 011h
    dw msg_HL_RES3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_BIT:
    db 0FBh
    db 011h
    dw msg_HL_BIT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_RLC:
    db 0FBh
    db 011h
    dw msg_IX_RLC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_SET3:
    db 0FBh
    db 011h
    dw msg_IX_SET3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_RES3:
    db 0FBh
    db 011h
    dw msg_IX_RES3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BIT:
    db 0FBh
    db 011h
    dw msg_IX_BIT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_RLC:
    db 0FBh
    db 011h
    dw msg_IY_RLC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_SET3:
    db 0FBh
    db 011h
    dw msg_IY_SET3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_RES3:
    db 0FBh
    db 011h
    dw msg_IY_RES3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BIT:
    db 0FBh
    db 011h
    dw msg_IY_BIT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,033h,042h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,033h,042h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_RLC:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,052h,04Ch,043h,00Dh,00Ah,024h
msg_HL_SET3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,045h,054h,033h,00Dh,00Ah,024h
msg_HL_RES3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,052h,045h,053h,033h,00Dh,00Ah,024h
msg_HL_BIT:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,042h,049h,054h,00Dh,00Ah,024h
msg_IX_RLC:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,052h,04Ch,043h,00Dh,00Ah,024h
msg_IX_SET3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,045h,054h,033h,00Dh,00Ah,024h
msg_IX_RES3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,052h,045h,053h,033h,00Dh,00Ah,024h
msg_IX_BIT:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,049h,054h,00Dh,00Ah,024h
msg_IY_RLC:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,052h,04Ch,043h,00Dh,00Ah,024h
msg_IY_SET3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,045h,054h,033h,00Dh,00Ah,024h
msg_IY_RES3:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,052h,045h,053h,033h,00Dh,00Ah,024h
msg_IY_BIT:
    db 041h,044h,04Ch,031h,033h,042h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,049h,054h,00Dh,00Ah,024h
