org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; MLT_BC_H
    db 001h,007h,006h,001h
    db 0EDh,04Ch,078h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,000h,0C2h
    dw fail_MLT_BC_H
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; MLT_BC_L
    db 001h,007h,006h,001h
    db 0EDh,04Ch,079h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,02Ah,0C2h
    dw fail_MLT_BC_L
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; MLT_DE_H
    db 011h,007h,006h,001h
    db 0EDh,05Ch,07Ah
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,000h,0C2h
    dw fail_MLT_DE_H
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; MLT_DE_L
    db 011h,007h,006h,001h
    db 0EDh,05Ch,07Bh
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,02Ah,0C2h
    dw fail_MLT_DE_L
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; MLT_HL_H
    db 021h,007h,006h,001h
    db 0EDh,06Ch,07Ch
    db 040h,0C3h
    dw check5
check5:
    db 0FEh,000h,0C2h
    dw fail_MLT_HL_H
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; MLT_HL_L
    db 021h,007h,006h,001h
    db 0EDh,06Ch,07Dh
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,02Ah,0C2h
    dw fail_MLT_HL_L
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_BC_H:
    db 0FBh
    db 011h
    dw msg_MLT_BC_H
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_BC_L:
    db 0FBh
    db 011h
    dw msg_MLT_BC_L
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_DE_H:
    db 0FBh
    db 011h
    dw msg_MLT_DE_H
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_DE_L:
    db 0FBh
    db 011h
    dw msg_MLT_DE_L
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_HL_H:
    db 0FBh
    db 011h
    dw msg_MLT_HL_H
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_MLT_HL_L:
    db 0FBh
    db 011h
    dw msg_MLT_HL_L
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_MLT_BC_H:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,042h,043h,05Fh,048h,00Dh,00Ah,024h
msg_MLT_BC_L:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,042h,043h,05Fh,04Ch,00Dh,00Ah,024h
msg_MLT_DE_H:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,044h,045h,05Fh,048h,00Dh,00Ah,024h
msg_MLT_DE_L:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,044h,045h,05Fh,04Ch,00Dh,00Ah,024h
msg_MLT_HL_H:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,048h,04Ch,05Fh,048h,00Dh,00Ah,024h
msg_MLT_HL_L:
    db 041h,044h,04Ch,031h,038h,04Dh,020h,046h,041h,049h,04Ch,020h,04Dh,04Ch,054h,05Fh,048h,04Ch,05Fh,04Ch,00Dh,00Ah,024h
