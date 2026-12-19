org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; JP_Z
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,066h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_JP_Z
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_JP_Z
    db 032h,005h,080h,002h
    db 0AFh,0CAh,000h,080h,002h
    db 03Eh,000h
    db 040h,0C3h
    dw ok_JP_Z
ok_JP_Z:
    db 0FEh,066h,0C2h
    dw fail_JP_Z
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; JP_NC
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,066h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_JP_NC
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_JP_NC
    db 032h,005h,080h,002h
    db 0AFh,0D2h,000h,080h,002h
    db 03Eh,000h
    db 040h,0C3h
    dw ok_JP_NC
ok_JP_NC:
    db 0FEh,066h,0C2h
    dw fail_JP_NC
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; JP_PE
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,066h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_JP_PE
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_JP_PE
    db 032h,005h,080h,002h
    db 0AFh,0EAh,000h,080h,002h
    db 03Eh,000h
    db 040h,0C3h
    dw ok_JP_PE
ok_JP_PE:
    db 0FEh,066h,0C2h
    dw fail_JP_PE
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; JP_P
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,066h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_JP_P
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_JP_P
    db 032h,005h,080h,002h
    db 0AFh,0F2h,000h,080h,002h
    db 03Eh,000h
    db 040h,0C3h
    dw ok_JP_P
ok_JP_P:
    db 0FEh,066h,0C2h
    dw fail_JP_P
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; JP_NZ
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,000h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_NZ
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_NZ
    db 032h,005h,080h,002h
    db 0AFh,0C2h,000h,080h,002h
    db 03Eh,077h
    db 040h,0C3h
    dw ok_NZ
ok_NZ:
    db 0FEh,077h,0C2h
    dw fail_JP_NZ
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; JP_C
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,000h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_C
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_C
    db 032h,005h,080h,002h
    db 0AFh,0DAh,000h,080h,002h
    db 03Eh,077h
    db 040h,0C3h
    dw ok_C
ok_C:
    db 0FEh,077h,0C2h
    dw fail_JP_C
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; JP_PO
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,000h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_PO
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_PO
    db 032h,005h,080h,002h
    db 0AFh,0E2h,000h,080h,002h
    db 03Eh,077h
    db 040h,0C3h
    dw ok_PO
ok_PO:
    db 0FEh,077h,0C2h
    dw fail_JP_PO
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; JP_M
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,000h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_M
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_M
    db 032h,005h,080h,002h
    db 0AFh,0FAh,000h,080h,002h
    db 03Eh,077h
    db 040h,0C3h
    dw ok_M
ok_M:
    db 0FEh,077h,0C2h
    dw fail_JP_M
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; JP_HL
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,068h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_HL
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_HL
    db 032h,005h,080h,002h
    db 021h,000h,080h,002h
    db 0E9h
ok_HL:
    db 0FEh,068h,0C2h
    dw fail_JP_HL
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; JP_IX
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,068h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_IX
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_IX
    db 032h,005h,080h,002h
    db 0DDh,021h,000h,080h,002h
    db 0DDh
    db 0E9h
ok_IX:
    db 0FEh,068h,0C2h
    dw fail_JP_IX
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; JP_IY
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,068h
    db 032h,001h,080h,002h
    db 03Eh,040h
    db 032h,002h,080h,002h
    db 03Eh,0C3h
    db 032h,003h,080h,002h
    db 03Eh
    db LOW ok_IY
    db 032h,004h,080h,002h
    db 03Eh
    db HIGH ok_IY
    db 032h,005h,080h,002h
    db 0FDh,021h,000h,080h,002h
    db 0FDh
    db 0E9h
ok_IY:
    db 0FEh,068h,0C2h
    dw fail_JP_IY
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_Z:
    db 0FBh
    db 011h
    dw msg_JP_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_NC:
    db 0FBh
    db 011h
    dw msg_JP_NC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_PE:
    db 0FBh
    db 011h
    dw msg_JP_PE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_P:
    db 0FBh
    db 011h
    dw msg_JP_P
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_NZ:
    db 0FBh
    db 011h
    dw msg_JP_NZ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_C:
    db 0FBh
    db 011h
    dw msg_JP_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_PO:
    db 0FBh
    db 011h
    dw msg_JP_PO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_M:
    db 0FBh
    db 011h
    dw msg_JP_M
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_HL:
    db 0FBh
    db 011h
    dw msg_JP_HL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_IX:
    db 0FBh
    db 011h
    dw msg_JP_IX
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_JP_IY:
    db 0FBh
    db 011h
    dw msg_JP_IY
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_JP_Z:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,05Ah,00Dh,00Ah,024h
msg_JP_NC:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,04Eh,043h,00Dh,00Ah,024h
msg_JP_PE:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,050h,045h,00Dh,00Ah,024h
msg_JP_P:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,050h,00Dh,00Ah,024h
msg_JP_NZ:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,04Eh,05Ah,00Dh,00Ah,024h
msg_JP_C:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,043h,00Dh,00Ah,024h
msg_JP_PO:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,050h,04Fh,00Dh,00Ah,024h
msg_JP_M:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,04Dh,00Dh,00Ah,024h
msg_JP_HL:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,048h,04Ch,00Dh,00Ah,024h
msg_JP_IX:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,049h,058h,00Dh,00Ah,024h
msg_JP_IY:
    db 041h,044h,04Ch,031h,036h,04Ah,020h,046h,041h,049h,04Ch,020h,04Ah,050h,05Fh,049h,059h,00Dh,00Ah,024h
