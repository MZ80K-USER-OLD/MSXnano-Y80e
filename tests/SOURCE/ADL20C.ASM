org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; Z80_TO_ADL
    db 031h,002h,000h,003h
    db 03Eh,03Eh
    db 032h,000h,080h,002h
    db 03Eh,067h
    db 032h,001h,080h,002h
    db 03Eh,05Bh
    db 032h,002h,080h,002h
    db 03Eh,0C9h
    db 032h,003h,080h,002h
    db 040h,0C3h
    dw mix_z80
mix_z80:
    db 0F3h,052h,0CDh,000h,080h,002h
z80_return:
    db 0FEh,067h,0C2h
    dw fail_Z80_TO_ADL
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; Z80_MARKER
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,002h,0C2h
    dw fail_Z80_MARKER
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; ADL_TO_Z80
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,049h
    db 032h,004h,080h,001h
    db 03Eh,0CDh
    db 032h,005h,080h,001h
    db 03Eh
    db LOW short_sub
    db 032h,006h,080h,001h
    db 03Eh
    db HIGH short_sub
    db 032h,007h,080h,001h
    db 03Eh,040h
    db 032h,008h,080h,001h
    db 03Eh,0C3h
    db 032h,009h,080h,001h
    db 03Eh
    db LOW adl_return
    db 032h,00Ah,080h,001h
    db 03Eh
    db HIGH adl_return
    db 032h,00Bh,080h,001h
    db 0C3h,000h,080h,001h
short_sub:
    db 03Eh,068h,049h,0C9h
adl_return:
    db 0FEh,068h,0C2h
    dw fail_ADL_TO_Z80
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; ADL_MARKER
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,003h,0C2h
    dw fail_ADL_MARKER
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; ADL_RET_U
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,001h,0C2h
    dw fail_ADL_RET_U
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z80_TO_ADL:
    db 0FBh
    db 011h
    dw msg_Z80_TO_ADL
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z80_MARKER:
    db 0FBh
    db 011h
    dw msg_Z80_MARKER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ADL_TO_Z80:
    db 0FBh
    db 011h
    dw msg_ADL_TO_Z80
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ADL_MARKER:
    db 0FBh
    db 011h
    dw msg_ADL_MARKER
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ADL_RET_U:
    db 0FBh
    db 011h
    dw msg_ADL_RET_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,030h,043h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,030h,043h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_Z80_TO_ADL:
    db 041h,044h,04Ch,032h,030h,043h,020h,046h,041h,049h,04Ch,020h,05Ah,038h,030h,05Fh,054h,04Fh,05Fh,041h,044h,04Ch,00Dh,00Ah,024h
msg_Z80_MARKER:
    db 041h,044h,04Ch,032h,030h,043h,020h,046h,041h,049h,04Ch,020h,05Ah,038h,030h,05Fh,04Dh,041h,052h,04Bh,045h,052h,00Dh,00Ah,024h
msg_ADL_TO_Z80:
    db 041h,044h,04Ch,032h,030h,043h,020h,046h,041h,049h,04Ch,020h,041h,044h,04Ch,05Fh,054h,04Fh,05Fh,05Ah,038h,030h,00Dh,00Ah,024h
msg_ADL_MARKER:
    db 041h,044h,04Ch,032h,030h,043h,020h,046h,041h,049h,04Ch,020h,041h,044h,04Ch,05Fh,04Dh,041h,052h,04Bh,045h,052h,00Dh,00Ah,024h
msg_ADL_RET_U:
    db 041h,044h,04Ch,032h,030h,043h,020h,046h,041h,049h,04Ch,020h,041h,044h,04Ch,05Fh,052h,045h,054h,05Fh,055h,00Dh,00Ah,024h
