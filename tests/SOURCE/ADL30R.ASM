org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; BANK2_PREFLIGHT
    db 03Eh,037h
    db 032h
    dw scratch
    db 000h
    db 03Eh,083h
    db 032h
    dw scratch
    db 002h
    db 03Ah
    dw scratch
    db 002h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,083h,0C2h
    dw fail_BANK2
    db 03Ah
    dw scratch
    db 0FEh,037h,0C2h
    dw fail_ALIAS
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; INSTALL_BANK2_STUB
    db 03Eh,03Eh
    db 032h
    dw stub
    db 002h
    db 03Eh,052h
    db 032h
    dw stub+1
    db 002h
    db 03Eh,001h
    db 032h
    dw stub+2
    db 002h
    db 03Eh,034h
    db 032h
    dw stub+3
    db 002h
    db 03Eh,012h
    db 032h
    dw stub+4
    db 002h
    db 03Eh,03Eh
    db 032h
    dw stub+5
    db 002h
    db 03Eh,000h
    db 032h
    dw stub+6
    db 002h
    db 03Eh,040h
    db 032h
    dw stub+7
    db 002h
    db 03Eh,0C3h
    db 032h
    dw stub+8
    db 002h
    db 040h,0C3h
    dw check2
check2:
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; HL_00
    db 021h
    dw return_HL_00
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_HL_00
short_HL_00:
    db 040h
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_HL_00
return_HL_00:
    db 0FEh,000h,0C2h
    dw fail_HL_00
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; IX_00
    db 021h
    dw return_IX_00
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0DDh,021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_IX_00
short_IX_00:
    db 040h
    db 0DDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IX_00
return_IX_00:
    db 0FEh,000h,0C2h
    dw fail_IX_00
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; IY_00
    db 021h
    dw return_IY_00
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0FDh,021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_IY_00
short_IY_00:
    db 040h
    db 0FDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IY_00
return_IY_00:
    db 0FEh,000h,0C2h
    dw fail_IY_00
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; HL_01
    db 021h
    dw return_HL_01
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_HL_01
short_HL_01:
    db 049h
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_HL_01
return_HL_01:
    db 0FEh,052h,0C2h
    dw fail_HL_01
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; IX_01
    db 021h
    dw return_IX_01
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0DDh,021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_IX_01
short_IX_01:
    db 049h
    db 0DDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IX_01
return_IX_01:
    db 0FEh,052h,0C2h
    dw fail_IX_01
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; IY_01
    db 021h
    dw return_IY_01
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0FDh,021h
    dw stub
    db 002h
    db 040h,0C3h
    dw short_IY_01
short_IY_01:
    db 049h
    db 0FDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IY_01
return_IY_01:
    db 0FEh,052h,0C2h
    dw fail_IY_01
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; HL_10
    db 021h
    dw return_HL_10
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 021h
    dw stub
    db 002h
    db 052h
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_HL_10
return_HL_10:
    db 0FEh,000h,0C2h
    dw fail_HL_10
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; IX_10
    db 021h
    dw return_IX_10
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0DDh,021h
    dw stub
    db 002h
    db 052h
    db 0DDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IX_10
return_IX_10:
    db 0FEh,000h,0C2h
    dw fail_IX_10
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; IY_10
    db 021h
    dw return_IY_10
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0FDh,021h
    dw stub
    db 002h
    db 052h
    db 0FDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IY_10
return_IY_10:
    db 0FEh,000h,0C2h
    dw fail_IY_10
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; HL_11
    db 021h
    dw return_HL_11
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 021h
    dw stub
    db 002h
    db 05Bh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_HL_11
return_HL_11:
    db 0FEh,052h,0C2h
    dw fail_HL_11
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; IX_11
    db 021h
    dw return_IX_11
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0DDh,021h
    dw stub
    db 002h
    db 05Bh
    db 0DDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IX_11
return_IX_11:
    db 0FEh,052h,0C2h
    dw fail_IX_11
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; IY_11
    db 021h
    dw return_IY_11
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0FDh,021h
    dw stub
    db 002h
    db 05Bh
    db 0FDh
    db 0E9h
    db 03Eh,0EEh,040h,0C3h
    dw return_IY_11
return_IY_11:
    db 0FEh,052h,0C2h
    dw fail_IY_11
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BANK2:
    db 0FBh
    db 011h
    dw msg_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ALIAS:
    db 0FBh
    db 011h
    dw msg_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_00:
    db 0FBh
    db 011h
    dw msg_HL_00
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_00:
    db 0FBh
    db 011h
    dw msg_IX_00
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_00:
    db 0FBh
    db 011h
    dw msg_IY_00
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_01:
    db 0FBh
    db 011h
    dw msg_HL_01
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_01:
    db 0FBh
    db 011h
    dw msg_IX_01
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_01:
    db 0FBh
    db 011h
    dw msg_IY_01
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_10:
    db 0FBh
    db 011h
    dw msg_HL_10
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_10:
    db 0FBh
    db 011h
    dw msg_IX_10
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_10:
    db 0FBh
    db 011h
    dw msg_IY_10
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_11:
    db 0FBh
    db 011h
    dw msg_HL_11
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_11:
    db 0FBh
    db 011h
    dw msg_IX_11
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_11:
    db 0FBh
    db 011h
    dw msg_IY_11
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,033h,030h,052h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,033h,030h,052h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK2:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_ALIAS:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_HL_00:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,030h,030h,00Dh,00Ah,024h
msg_IX_00:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,030h,030h,00Dh,00Ah,024h
msg_IY_00:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,030h,030h,00Dh,00Ah,024h
msg_HL_01:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,030h,031h,00Dh,00Ah,024h
msg_IX_01:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,030h,031h,00Dh,00Ah,024h
msg_IY_01:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,030h,031h,00Dh,00Ah,024h
msg_HL_10:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,031h,030h,00Dh,00Ah,024h
msg_IX_10:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,031h,030h,00Dh,00Ah,024h
msg_IY_10:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,031h,030h,00Dh,00Ah,024h
msg_HL_11:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,031h,031h,00Dh,00Ah,024h
msg_IX_11:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,031h,031h,00Dh,00Ah,024h
msg_IY_11:
    db 041h,044h,04Ch,033h,030h,052h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,031h,031h,00Dh,00Ah,024h
stub:
    db 03Eh,051h,001h,034h,012h,03Eh,000h,040h,0C3h,000h,000h,000h
scratch:
    db 000h
