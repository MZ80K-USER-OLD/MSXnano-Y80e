org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; CPIR
    db 03Eh,011h
    db 032h,0FFh,0FFh,001h
    db 03Eh,055h
    db 032h,000h,000h,002h
    db 03Eh,079h
    db 032h,001h,000h,002h
    db 021h,0FFh,0FFh,001h
    db 001h,003h,000h,000h
    db 03Eh,055h
    db 0EDh,0B1h
    db 040h,0C3h
    dw cmp_CPIR
cmp_CPIR:
    db 0C2h
    dw fail_CPIR_Z
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; CPIR_HL
    db 07Eh
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,079h,0C2h
    dw fail_CPIR_HL
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; CPIR_BC
    db 0EDh,043h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,001h,0C2h
    dw fail_CPIR_BC
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; CPIR_BCU
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,000h,0C2h
    dw fail_CPIR_BCU
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; CPDR
    db 03Eh,011h
    db 032h,000h,000h,002h
    db 03Eh,055h
    db 032h,0FFh,0FFh,001h
    db 03Eh,079h
    db 032h,0FEh,0FFh,001h
    db 021h,000h,000h,002h
    db 001h,003h,000h,000h
    db 03Eh,055h
    db 0EDh,0B9h
    db 040h,0C3h
    dw cmp_CPDR
cmp_CPDR:
    db 0C2h
    dw fail_CPDR_Z
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; CPDR_HL
    db 07Eh
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,079h,0C2h
    dw fail_CPDR_HL
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; CPDR_BC
    db 0EDh,043h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,001h,0C2h
    dw fail_CPDR_BC
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; CPDR_BCU
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,000h,0C2h
    dw fail_CPDR_BCU
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; LDI_BCU
    db 03Eh,05Dh
    db 032h,0FFh,0FFh,001h
    db 021h,0FFh,0FFh,001h
    db 011h,0FFh,0FFh,003h
    db 001h,000h,000h,001h
    db 0EDh,0A0h,0EDh,043h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,0FFh,0C2h
    dw fail_BC_LO
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; BC_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,0FFh,0C2h
    dw fail_BC_HI
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; BC_U
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,000h,0C2h
    dw fail_BC_U
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; LDI_DATA
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,003h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,05Dh,0C2h
    dw fail_LDI_DATA
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPIR_Z:
    db 0FBh
    db 011h
    dw msg_CPIR_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPIR_HL:
    db 0FBh
    db 011h
    dw msg_CPIR_HL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPIR_BC:
    db 0FBh
    db 011h
    dw msg_CPIR_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPIR_BCU:
    db 0FBh
    db 011h
    dw msg_CPIR_BCU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPDR_Z:
    db 0FBh
    db 011h
    dw msg_CPDR_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPDR_HL:
    db 0FBh
    db 011h
    dw msg_CPDR_HL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPDR_BC:
    db 0FBh
    db 011h
    dw msg_CPDR_BC
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_CPDR_BCU:
    db 0FBh
    db 011h
    dw msg_CPDR_BCU
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_LO:
    db 0FBh
    db 011h
    dw msg_BC_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_HI:
    db 0FBh
    db 011h
    dw msg_BC_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BC_U:
    db 0FBh
    db 011h
    dw msg_BC_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LDI_DATA:
    db 0FBh
    db 011h
    dw msg_LDI_DATA
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,037h,043h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,037h,043h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_CPIR_Z:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,049h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_CPIR_HL:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,049h,052h,05Fh,048h,04Ch,00Dh,00Ah,024h
msg_CPIR_BC:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,049h,052h,05Fh,042h,043h,00Dh,00Ah,024h
msg_CPIR_BCU:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,049h,052h,05Fh,042h,043h,055h,00Dh,00Ah,024h
msg_CPDR_Z:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,044h,052h,05Fh,05Ah,00Dh,00Ah,024h
msg_CPDR_HL:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,044h,052h,05Fh,048h,04Ch,00Dh,00Ah,024h
msg_CPDR_BC:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,044h,052h,05Fh,042h,043h,00Dh,00Ah,024h
msg_CPDR_BCU:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,043h,050h,044h,052h,05Fh,042h,043h,055h,00Dh,00Ah,024h
msg_BC_LO:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BC_HI:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,048h,049h,00Dh,00Ah,024h
msg_BC_U:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,042h,043h,05Fh,055h,00Dh,00Ah,024h
msg_LDI_DATA:
    db 041h,044h,04Ch,031h,037h,043h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,049h,05Fh,044h,041h,054h,041h,00Dh,00Ah,024h
