org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; LDIR
    db 03Eh,061h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,003h
    db 03Eh,062h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,003h
    db 03Eh,063h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,000h,000h,004h
    db 03Eh,064h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,004h
    db 03Eh,098h
    db 032h,0FDh,0FFh,003h
    db 03Eh,099h
    db 032h,002h,000h,004h
    db 021h,0FEh,0FFh,001h
    db 011h,0FEh,0FFh,003h
    db 001h,004h,000h,000h
    db 0EDh,0B0h
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,003h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,061h,0C2h
    dw fail_LDIR_0
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; LDIR_1
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,003h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,062h,0C2h
    dw fail_LDIR_1
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; LDIR_2
    db 03Eh,0A5h
    db 03Ah,000h,000h,004h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,063h,0C2h
    dw fail_LDIR_2
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; LDIR_3
    db 03Eh,0A5h
    db 03Ah,001h,000h,004h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,064h,0C2h
    dw fail_LDIR_3
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; LDIR_PRE
    db 03Eh,0A5h
    db 03Ah,0FDh,0FFh,003h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,098h,0C2h
    dw fail_LDIR_PRE
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; LDIR_POST
    db 03Eh,0A5h
    db 03Ah,002h,000h,004h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,099h,0C2h
    dw fail_LDIR_POST
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; LDDR
    db 03Eh,061h
    db 032h,001h,000h,002h
    db 03Eh,0A8h
    db 032h,001h,000h,004h
    db 03Eh,062h
    db 032h,000h,000h,002h
    db 03Eh,0A8h
    db 032h,000h,000h,004h
    db 03Eh,063h
    db 032h,0FFh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FFh,0FFh,003h
    db 03Eh,064h
    db 032h,0FEh,0FFh,001h
    db 03Eh,0A8h
    db 032h,0FEh,0FFh,003h
    db 03Eh,098h
    db 032h,002h,000h,004h
    db 03Eh,099h
    db 032h,0FDh,0FFh,003h
    db 021h,001h,000h,002h
    db 011h,001h,000h,004h
    db 001h,004h,000h,000h
    db 0EDh,0B8h
    db 03Eh,0A5h
    db 03Ah,001h,000h,004h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,061h,0C2h
    dw fail_LDDR_0
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; LDDR_1
    db 03Eh,0A5h
    db 03Ah,000h,000h,004h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,062h,0C2h
    dw fail_LDDR_1
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; LDDR_2
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,003h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,063h,0C2h
    dw fail_LDDR_2
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; LDDR_3
    db 03Eh,0A5h
    db 03Ah,0FEh,0FFh,003h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,064h,0C2h
    dw fail_LDDR_3
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; LDDR_PRE
    db 03Eh,0A5h
    db 03Ah,002h,000h,004h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,098h,0C2h
    dw fail_LDDR_PRE
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; LDDR_POST
    db 03Eh,0A5h
    db 03Ah,0FDh,0FFh,003h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,099h,0C2h
    dw fail_LDDR_POST
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_0:
    db 0FBh
    db 011h
    dw msg_LDIR_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_1:
    db 0FBh
    db 011h
    dw msg_LDIR_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_2:
    db 0FBh
    db 011h
    dw msg_LDIR_2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_3:
    db 0FBh
    db 011h
    dw msg_LDIR_3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_PRE:
    db 0FBh
    db 011h
    dw msg_LDIR_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDIR_POST:
    db 0FBh
    db 011h
    dw msg_LDIR_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_0:
    db 0FBh
    db 011h
    dw msg_LDDR_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_1:
    db 0FBh
    db 011h
    dw msg_LDDR_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_2:
    db 0FBh
    db 011h
    dw msg_LDDR_2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_3:
    db 0FBh
    db 011h
    dw msg_LDDR_3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_PRE:
    db 0FBh
    db 011h
    dw msg_LDDR_PRE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDDR_POST:
    db 0FBh
    db 011h
    dw msg_LDDR_POST
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,037h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,037h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_LDIR_0:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,030h,00Dh,00Ah,024h
msg_LDIR_1:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,031h,00Dh,00Ah,024h
msg_LDIR_2:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,032h,00Dh,00Ah,024h
msg_LDIR_3:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,033h,00Dh,00Ah,024h
msg_LDIR_PRE:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_LDIR_POST:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,052h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
msg_LDDR_0:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,030h,00Dh,00Ah,024h
msg_LDDR_1:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,031h,00Dh,00Ah,024h
msg_LDDR_2:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,032h,00Dh,00Ah,024h
msg_LDDR_3:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,033h,00Dh,00Ah,024h
msg_LDDR_PRE:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,050h,052h,045h,00Dh,00Ah,024h
msg_LDDR_POST:
    db 041h,044h,04Ch,031h,037h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,044h,052h,05Fh,050h,04Fh,053h,054h,00Dh,00Ah,024h
