org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; HL_ADD
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 0B7h
    db 086h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,048h,0C2h
    dw fail_HL_ADD
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; HL_ADC
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 037h
    db 08Eh
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,049h,0C2h
    dw fail_HL_ADC
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; HL_SUB
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 0B7h
    db 096h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,024h,0C2h
    dw fail_HL_SUB
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; HL_SBC
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 037h
    db 09Eh
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,023h,0C2h
    dw fail_HL_SBC
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; HL_AND
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 0B7h
    db 0A6h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,012h,0C2h
    dw fail_HL_AND
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; HL_XOR
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 0B7h
    db 0AEh
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,024h,0C2h
    dw fail_HL_XOR
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; HL_OR
    db 03Eh,012h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,036h
    db 0B7h
    db 0B6h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,036h,0C2h
    dw fail_HL_OR
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; HL_CP
    db 03Eh,055h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 03Eh,055h
    db 0BEh
    db 040h,0C3h
    dw cpcheckHL
cpcheckHL:
    db 0C2h
    dw fail_HL_CP
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; HL_INC
    db 03Eh,07Fh
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 034h
    db 03Eh,0A5h
    db 03Ah,080h,0FFh,002h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,080h,0C2h
    dw fail_HL_INC
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; HL_DEC
    db 03Eh,080h
    db 032h,080h,0FFh,002h
    db 021h,080h,0FFh,002h
    db 035h
    db 03Eh,0A5h
    db 03Ah,080h,0FFh,002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,07Fh,0C2h
    dw fail_HL_DEC
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; IX_ADD
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 0B7h
    db 0DDh,086h,001h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,048h,0C2h
    dw fail_IX_ADD
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; IX_ADC
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 037h
    db 0DDh,08Eh,001h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,049h,0C2h
    dw fail_IX_ADC
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; IX_SUB
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 0B7h
    db 0DDh,096h,001h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,024h,0C2h
    dw fail_IX_SUB
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IX_SBC
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 037h
    db 0DDh,09Eh,001h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,023h,0C2h
    dw fail_IX_SBC
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; IX_AND
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 0B7h
    db 0DDh,0A6h,001h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,012h,0C2h
    dw fail_IX_AND
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; IX_XOR
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 0B7h
    db 0DDh,0AEh,001h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,024h,0C2h
    dw fail_IX_XOR
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; IX_OR
    db 03Eh,012h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,036h
    db 0B7h
    db 0DDh,0B6h,001h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,036h,0C2h
    dw fail_IX_OR
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; IX_CP
    db 03Eh,055h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,055h
    db 0DDh,0BEh,001h
    db 040h,0C3h
    dw cpcheckIX
cpcheckIX:
    db 0C2h
    dw fail_IX_CP
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; IX_INC
    db 03Eh,07Fh
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,034h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,080h,0C2h
    dw fail_IX_INC
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; IX_DEC
    db 03Eh,080h
    db 032h,000h,000h,002h
    db 0DDh,021h,0FFh,0FFh,001h
    db 0DDh,035h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,07Fh,0C2h
    dw fail_IX_DEC
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; IY_ADD
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 0B7h
    db 0FDh,086h,0FFh
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,048h,0C2h
    dw fail_IY_ADD
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; IY_ADC
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 037h
    db 0FDh,08Eh,0FFh
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,049h,0C2h
    dw fail_IY_ADC
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; IY_SUB
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 0B7h
    db 0FDh,096h,0FFh
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,024h,0C2h
    dw fail_IY_SUB
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; IY_SBC
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 037h
    db 0FDh,09Eh,0FFh
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,023h,0C2h
    dw fail_IY_SBC
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; IY_AND
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 0B7h
    db 0FDh,0A6h,0FFh
    db 040h,0C3h
    dw check25
check25:
    db 0FEh,012h,0C2h
    dw fail_IY_AND
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; IY_XOR
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 0B7h
    db 0FDh,0AEh,0FFh
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,024h,0C2h
    dw fail_IY_XOR
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; IY_OR
    db 03Eh,012h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,036h
    db 0B7h
    db 0FDh,0B6h,0FFh
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,036h,0C2h
    dw fail_IY_OR
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; IY_CP
    db 03Eh,055h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,055h
    db 0FDh,0BEh,0FFh
    db 040h,0C3h
    dw cpcheckIY
cpcheckIY:
    db 0C2h
    dw fail_IY_CP
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; IY_INC
    db 03Eh,07Fh
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,034h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check29
check29:
    db 0FEh,080h,0C2h
    dw fail_IY_INC
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; IY_DEC
    db 03Eh,080h
    db 032h,0FFh,0FFh,002h
    db 0FDh,021h,000h,000h,003h
    db 0FDh,035h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,07Fh,0C2h
    dw fail_IY_DEC
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_ADD:
    db 0FBh
    db 011h
    dw msg_HL_ADD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_ADC:
    db 0FBh
    db 011h
    dw msg_HL_ADC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_SUB:
    db 0FBh
    db 011h
    dw msg_HL_SUB
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_SBC:
    db 0FBh
    db 011h
    dw msg_HL_SBC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_AND:
    db 0FBh
    db 011h
    dw msg_HL_AND
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_XOR:
    db 0FBh
    db 011h
    dw msg_HL_XOR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_OR:
    db 0FBh
    db 011h
    dw msg_HL_OR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_CP:
    db 0FBh
    db 011h
    dw msg_HL_CP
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
fail_IX_ADD:
    db 0FBh
    db 011h
    dw msg_IX_ADD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ADC:
    db 0FBh
    db 011h
    dw msg_IX_ADC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_SUB:
    db 0FBh
    db 011h
    dw msg_IX_SUB
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_SBC:
    db 0FBh
    db 011h
    dw msg_IX_SBC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_AND:
    db 0FBh
    db 011h
    dw msg_IX_AND
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_XOR:
    db 0FBh
    db 011h
    dw msg_IX_XOR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_OR:
    db 0FBh
    db 011h
    dw msg_IX_OR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_CP:
    db 0FBh
    db 011h
    dw msg_IX_CP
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
fail_IY_ADD:
    db 0FBh
    db 011h
    dw msg_IY_ADD
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ADC:
    db 0FBh
    db 011h
    dw msg_IY_ADC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_SUB:
    db 0FBh
    db 011h
    dw msg_IY_SUB
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_SBC:
    db 0FBh
    db 011h
    dw msg_IY_SBC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_AND:
    db 0FBh
    db 011h
    dw msg_IY_AND
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_XOR:
    db 0FBh
    db 011h
    dw msg_IY_XOR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_OR:
    db 0FBh
    db 011h
    dw msg_IY_OR
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_CP:
    db 0FBh
    db 011h
    dw msg_IY_CP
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
    db 041h,044h,04Ch,031h,033h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,033h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_ADD:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,044h,044h,00Dh,00Ah,024h
msg_HL_ADC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,044h,043h,00Dh,00Ah,024h
msg_HL_SUB:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,055h,042h,00Dh,00Ah,024h
msg_HL_SBC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,042h,043h,00Dh,00Ah,024h
msg_HL_AND:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,04Eh,044h,00Dh,00Ah,024h
msg_HL_XOR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,058h,04Fh,052h,00Dh,00Ah,024h
msg_HL_OR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Fh,052h,00Dh,00Ah,024h
msg_HL_CP:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,043h,050h,00Dh,00Ah,024h
msg_HL_INC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_HL_DEC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_IX_ADD:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,044h,044h,00Dh,00Ah,024h
msg_IX_ADC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,044h,043h,00Dh,00Ah,024h
msg_IX_SUB:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,055h,042h,00Dh,00Ah,024h
msg_IX_SBC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,042h,043h,00Dh,00Ah,024h
msg_IX_AND:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,04Eh,044h,00Dh,00Ah,024h
msg_IX_XOR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,058h,04Fh,052h,00Dh,00Ah,024h
msg_IX_OR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Fh,052h,00Dh,00Ah,024h
msg_IX_CP:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,050h,00Dh,00Ah,024h
msg_IX_INC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_IX_DEC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,044h,045h,043h,00Dh,00Ah,024h
msg_IY_ADD:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,044h,044h,00Dh,00Ah,024h
msg_IY_ADC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,044h,043h,00Dh,00Ah,024h
msg_IY_SUB:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,055h,042h,00Dh,00Ah,024h
msg_IY_SBC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,042h,043h,00Dh,00Ah,024h
msg_IY_AND:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,04Eh,044h,00Dh,00Ah,024h
msg_IY_XOR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,058h,04Fh,052h,00Dh,00Ah,024h
msg_IY_OR:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Fh,052h,00Dh,00Ah,024h
msg_IY_CP:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,050h,00Dh,00Ah,024h
msg_IY_INC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,049h,04Eh,043h,00Dh,00Ah,024h
msg_IY_DEC:
    db 041h,044h,04Ch,031h,033h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,044h,045h,043h,00Dh,00Ah,024h
