org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; LIS
    db 021h,080h,081h,002h
    db 049h,021h,034h,012h
    db 022h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,000h,0C2h
    dw fail_LIS_U
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; LIS_LO
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,034h,0C2h
    dw fail_LIS_LO
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; LIS_H
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,012h,0C2h
    dw fail_LIS_H
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; LIL
    db 05Bh,021h,078h,056h,003h
    db 022h,000h,080h,004h
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,003h,0C2h
    dw fail_LIL_U
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; LIL_LO
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,078h,0C2h
    dw fail_LIL_LO
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; LIL_H
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,056h,0C2h
    dw fail_LIL_H
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; SIS
    db 040h,021h,034h,012h,07Ch
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,012h,0C2h
    dw fail_SIS_HI
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; SIS_LOW
    db 07Dh
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,034h,0C2h
    dw fail_SIS_LO
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; SIL
    db 052h,021h,034h,012h,099h,07Ch
    db 040h,0C3h
    dw check9
check9:
    db 0FEh,012h,0C2h
    dw fail_SIL_HI
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; SIL_LOW
    db 07Dh
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,034h,0C2h
    dw fail_SIL_LO
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_U:
    db 0FBh
    db 011h
    dw msg_LIS_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_LO:
    db 0FBh
    db 011h
    dw msg_LIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_H:
    db 0FBh
    db 011h
    dw msg_LIS_H
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_U:
    db 0FBh
    db 011h
    dw msg_LIL_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_LO:
    db 0FBh
    db 011h
    dw msg_LIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_H:
    db 0FBh
    db 011h
    dw msg_LIL_H
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_HI:
    db 0FBh
    db 011h
    dw msg_SIS_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_LO:
    db 0FBh
    db 011h
    dw msg_SIS_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_HI:
    db 0FBh
    db 011h
    dw msg_SIL_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_LO:
    db 0FBh
    db 011h
    dw msg_SIL_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,030h,053h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,030h,053h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_LIS_U:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,055h,00Dh,00Ah,024h
msg_LIS_LO:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_LIS_H:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,048h,00Dh,00Ah,024h
msg_LIL_U:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,055h,00Dh,00Ah,024h
msg_LIL_LO:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_LIL_H:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,048h,00Dh,00Ah,024h
msg_SIS_HI:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,048h,049h,00Dh,00Ah,024h
msg_SIS_LO:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_SIL_HI:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,048h,049h,00Dh,00Ah,024h
msg_SIL_LO:
    db 041h,044h,04Ch,032h,030h,053h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,04Ch,04Fh,00Dh,00Ah,024h
