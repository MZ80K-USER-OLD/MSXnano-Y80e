org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; SP_HL
    db 021h,002h,000h,003h
    db 0F9h
    db 0EDh,073h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,003h,0C2h
    dw fail_SP_HL
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; SP_HL_LO
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,002h,0C2h
    dw fail_SP_HL_LO
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; SP_HL_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,000h,0C2h
    dw fail_SP_HL_HI
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; EX_HL
    db 031h,0FFh,0FFh,002h
    db 03Eh,080h
    db 032h,0FFh,0FFh,002h
    db 03Eh,090h
    db 032h,000h,000h,003h
    db 03Eh,002h
    db 032h,001h,000h,003h
    db 03Eh,06Eh
    db 032h,080h,090h,002h
    db 021h,080h,091h,001h
    db 0E3h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,06Eh,0C2h
    dw fail_EX_HL_REG
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; EX_HL_MEM0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,080h,0C2h
    dw fail_EX_HL_MEM0
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; EX_HL_MEM1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,091h,0C2h
    dw fail_EX_HL_MEM1
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; EX_HL_MEM2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,001h,0C2h
    dw fail_EX_HL_MEM2
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; SP_IX
    db 0DDh,021h,002h,000h,003h
    db 0DDh
    db 0F9h
    db 0EDh,073h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,003h,0C2h
    dw fail_SP_IX
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; SP_IX_LO
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,002h,0C2h
    dw fail_SP_IX_LO
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; SP_IX_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,000h,0C2h
    dw fail_SP_IX_HI
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; EX_IX
    db 031h,0FFh,0FFh,002h
    db 03Eh,080h
    db 032h,0FFh,0FFh,002h
    db 03Eh,090h
    db 032h,000h,000h,003h
    db 03Eh,002h
    db 032h,001h,000h,003h
    db 03Eh,06Eh
    db 032h,080h,090h,002h
    db 0DDh,021h,080h,091h,001h
    db 0DDh
    db 0E3h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,06Eh,0C2h
    dw fail_EX_IX_REG
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; EX_IX_MEM0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,080h,0C2h
    dw fail_EX_IX_MEM0
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; EX_IX_MEM1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check13
check13:
    db 0FEh,091h,0C2h
    dw fail_EX_IX_MEM1
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; EX_IX_MEM2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,001h,0C2h
    dw fail_EX_IX_MEM2
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; SP_IY
    db 0FDh,021h,002h,000h,003h
    db 0FDh
    db 0F9h
    db 0EDh,073h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,003h,0C2h
    dw fail_SP_IY
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; SP_IY_LO
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,002h,0C2h
    dw fail_SP_IY_LO
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; SP_IY_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check17
check17:
    db 0FEh,000h,0C2h
    dw fail_SP_IY_HI
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; EX_IY
    db 031h,0FFh,0FFh,002h
    db 03Eh,080h
    db 032h,0FFh,0FFh,002h
    db 03Eh,090h
    db 032h,000h,000h,003h
    db 03Eh,002h
    db 032h,001h,000h,003h
    db 03Eh,06Eh
    db 032h,080h,090h,002h
    db 0FDh,021h,080h,091h,001h
    db 0FDh
    db 0E3h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,06Eh,0C2h
    dw fail_EX_IY_REG
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; EX_IY_MEM0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,080h,0C2h
    dw fail_EX_IY_MEM0
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; EX_IY_MEM1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,091h,0C2h
    dw fail_EX_IY_MEM1
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; EX_IY_MEM2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check21
check21:
    db 0FEh,001h,0C2h
    dw fail_EX_IY_MEM2
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; LD_SP_ABS
    db 03Eh,002h
    db 032h,000h,080h,004h
    db 03Eh,000h
    db 032h,001h,080h,004h
    db 03Eh,003h
    db 032h,002h,080h,004h
    db 0EDh,07Bh,000h,080h,004h
    db 021h,080h,091h,002h
    db 0E5h
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,002h,0C2h
    dw fail_LD_SP_ABS
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_HL:
    db 0FBh
    db 011h
    dw msg_SP_HL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_HL_LO:
    db 0FBh
    db 011h
    dw msg_SP_HL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_HL_HI:
    db 0FBh
    db 011h
    dw msg_SP_HL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_HL_REG:
    db 0FBh
    db 011h
    dw msg_EX_HL_REG
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_HL_MEM0:
    db 0FBh
    db 011h
    dw msg_EX_HL_MEM0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_HL_MEM1:
    db 0FBh
    db 011h
    dw msg_EX_HL_MEM1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_HL_MEM2:
    db 0FBh
    db 011h
    dw msg_EX_HL_MEM2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IX:
    db 0FBh
    db 011h
    dw msg_SP_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IX_LO:
    db 0FBh
    db 011h
    dw msg_SP_IX_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IX_HI:
    db 0FBh
    db 011h
    dw msg_SP_IX_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IX_REG:
    db 0FBh
    db 011h
    dw msg_EX_IX_REG
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IX_MEM0:
    db 0FBh
    db 011h
    dw msg_EX_IX_MEM0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IX_MEM1:
    db 0FBh
    db 011h
    dw msg_EX_IX_MEM1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IX_MEM2:
    db 0FBh
    db 011h
    dw msg_EX_IX_MEM2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IY:
    db 0FBh
    db 011h
    dw msg_SP_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IY_LO:
    db 0FBh
    db 011h
    dw msg_SP_IY_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SP_IY_HI:
    db 0FBh
    db 011h
    dw msg_SP_IY_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IY_REG:
    db 0FBh
    db 011h
    dw msg_EX_IY_REG
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IY_MEM0:
    db 0FBh
    db 011h
    dw msg_EX_IY_MEM0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IY_MEM1:
    db 0FBh
    db 011h
    dw msg_EX_IY_MEM1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_IY_MEM2:
    db 0FBh
    db 011h
    dw msg_EX_IY_MEM2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LD_SP_ABS:
    db 0FBh
    db 011h
    dw msg_LD_SP_ABS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,035h,058h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,035h,058h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_SP_HL:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,048h,04Ch,00Dh,00Ah,024h
msg_SP_HL_LO:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,048h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_HL_HI:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,048h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_EX_HL_REG:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,048h,04Ch,05Fh,052h,045h,047h,00Dh,00Ah,024h
msg_EX_HL_MEM0:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,048h,04Ch,05Fh,04Dh,045h,04Dh,030h,00Dh,00Ah,024h
msg_EX_HL_MEM1:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,048h,04Ch,05Fh,04Dh,045h,04Dh,031h,00Dh,00Ah,024h
msg_EX_HL_MEM2:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,048h,04Ch,05Fh,04Dh,045h,04Dh,032h,00Dh,00Ah,024h
msg_SP_IX:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,058h,00Dh,00Ah,024h
msg_SP_IX_LO:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,058h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_IX_HI:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,058h,05Fh,048h,049h,00Dh,00Ah,024h
msg_EX_IX_REG:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,058h,05Fh,052h,045h,047h,00Dh,00Ah,024h
msg_EX_IX_MEM0:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,058h,05Fh,04Dh,045h,04Dh,030h,00Dh,00Ah,024h
msg_EX_IX_MEM1:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,058h,05Fh,04Dh,045h,04Dh,031h,00Dh,00Ah,024h
msg_EX_IX_MEM2:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,058h,05Fh,04Dh,045h,04Dh,032h,00Dh,00Ah,024h
msg_SP_IY:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,059h,00Dh,00Ah,024h
msg_SP_IY_LO:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,059h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SP_IY_HI:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,053h,050h,05Fh,049h,059h,05Fh,048h,049h,00Dh,00Ah,024h
msg_EX_IY_REG:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,059h,05Fh,052h,045h,047h,00Dh,00Ah,024h
msg_EX_IY_MEM0:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,059h,05Fh,04Dh,045h,04Dh,030h,00Dh,00Ah,024h
msg_EX_IY_MEM1:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,059h,05Fh,04Dh,045h,04Dh,031h,00Dh,00Ah,024h
msg_EX_IY_MEM2:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,049h,059h,05Fh,04Dh,045h,04Dh,032h,00Dh,00Ah,024h
msg_LD_SP_ABS:
    db 041h,044h,04Ch,031h,035h,058h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,05Fh,053h,050h,05Fh,041h,042h,053h,00Dh,00Ah,024h
