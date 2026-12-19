org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0D9h,0C5h,0D5h,0E5h,0D9h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; DEHL
    db 03Eh,058h
    db 032h,000h,082h,002h
    db 03Eh,093h
    db 032h,000h,082h,001h
    db 011h,000h,082h,002h
    db 021h,000h,082h,001h
    db 0EBh
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,058h,0C2h
    dw fail_EX_DEHL
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; DEHL2
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,093h,0C2h
    dw fail_EX_HLDE
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; BC_EXX
    db 03Eh,069h
    db 032h,080h,082h,002h
    db 03Eh,096h
    db 032h,080h,082h,001h
    db 001h,080h,082h,001h
    db 0D9h
    db 001h,080h,082h,002h
    db 0D9h
    db 03Eh,0A5h
    db 00Ah
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,096h,0C2h
    dw fail_BC_EXX_MAIN
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; BC_EXX2
    db 0D9h
    db 03Eh,0A5h
    db 00Ah
    db 0D9h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,069h,0C2h
    dw fail_BC_EXX_ALT
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; DE_EXX
    db 03Eh,069h
    db 032h,080h,082h,002h
    db 03Eh,096h
    db 032h,080h,082h,001h
    db 011h,080h,082h,001h
    db 0D9h
    db 011h,080h,082h,002h
    db 0D9h
    db 03Eh,0A5h
    db 01Ah
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,096h,0C2h
    dw fail_DE_EXX_MAIN
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; DE_EXX2
    db 0D9h
    db 03Eh,0A5h
    db 01Ah
    db 0D9h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,069h,0C2h
    dw fail_DE_EXX_ALT
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; HL_EXX
    db 03Eh,069h
    db 032h,080h,082h,002h
    db 03Eh,096h
    db 032h,080h,082h,001h
    db 021h,080h,082h,001h
    db 0D9h
    db 021h,080h,082h,002h
    db 0D9h
    db 03Eh,0A5h
    db 07Eh
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,096h,0C2h
    dw fail_HL_EXX_MAIN
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; HL_EXX2
    db 0D9h
    db 03Eh,0A5h
    db 07Eh
    db 0D9h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,069h,0C2h
    dw fail_HL_EXX_ALT
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_DEHL:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_EX_DEHL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_EX_HLDE:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_EX_HLDE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_EXX_MAIN:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_BC_EXX_MAIN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_EXX_ALT:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_BC_EXX_ALT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_EXX_MAIN:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_DE_EXX_MAIN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_DE_EXX_ALT:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_DE_EXX_ALT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_EXX_MAIN:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_HL_EXX_MAIN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_EXX_ALT:
    db 0D9h,0E1h,0D1h,0C1h,0D9h
    db 0FBh
    db 011h
    dw msg_HL_EXX_ALT
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,034h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,034h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_EX_DEHL:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,044h,045h,048h,04Ch,00Dh,00Ah,024h
msg_EX_HLDE:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,045h,058h,05Fh,048h,04Ch,044h,045h,00Dh,00Ah,024h
msg_BC_EXX_MAIN:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,045h,058h,058h,05Fh,04Dh,041h,049h,04Eh,00Dh,00Ah,024h
msg_BC_EXX_ALT:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,045h,058h,058h,05Fh,041h,04Ch,054h,00Dh,00Ah,024h
msg_DE_EXX_MAIN:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,045h,058h,058h,05Fh,04Dh,041h,049h,04Eh,00Dh,00Ah,024h
msg_DE_EXX_ALT:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,044h,045h,05Fh,045h,058h,058h,05Fh,041h,04Ch,054h,00Dh,00Ah,024h
msg_HL_EXX_MAIN:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,045h,058h,058h,05Fh,04Dh,041h,049h,04Eh,00Dh,00Ah,024h
msg_HL_EXX_ALT:
    db 041h,044h,04Ch,031h,034h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,045h,058h,058h,05Fh,041h,04Ch,054h,00Dh,00Ah,024h
