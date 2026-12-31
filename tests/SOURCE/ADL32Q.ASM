org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
    db 0EDh,056h,03Ah,09Eh,0FCh,032h
    dw starttick
    db 021h,0FFh,0FFh,0FBh
loop:
    db 03Eh,069h
    db 049h,001h,034h,012h,052h,011h,078h,056h,03Ch
    db 0FEh,069h,0C2h
    dw fail_LIS_SIL_LEN
    db 078h
    db 0FEh,012h,0C2h
    dw fail_LIS_B
    db 079h
    db 0FEh,034h,0C2h
    dw fail_LIS_C
    db 07Ah
    db 0FEh,056h,0C2h
    dw fail_SIL_D
    db 07Bh
    db 0FEh,078h,0C2h
    dw fail_SIL_E
    db 03Eh,069h
    db 05Bh,001h,0CDh,0ABh,03Ch,040h,011h,0FEh,0BAh
    db 0FEh,069h,0C2h
    dw fail_LIL_SIS_LEN
    db 078h
    db 0FEh,0ABh,0C2h
    dw fail_LIL_B
    db 079h
    db 0FEh,0CDh,0C2h
    dw fail_LIL_C
    db 07Ah
    db 0FEh,0BAh,0C2h
    dw fail_SIS_D
    db 07Bh
    db 0FEh,0FEh,0C2h
    dw fail_SIS_E
    db 03Ah,09Eh,0FCh,047h,03Ah
    dw starttick
    db 04Fh,078h,091h,0FEh,004h,0D2h
    dw passed
    db 02Bh,07Ch,0B5h,0C2h
    dw loop
    db 0C3h
    dw fail_NO_IRQ
passed:
    db 0F3h
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_SIL_LEN:
    db 0FBh
    db 011h
    dw msg_LIS_SIL_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_B:
    db 0FBh
    db 011h
    dw msg_LIS_B
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIS_C:
    db 0FBh
    db 011h
    dw msg_LIS_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_D:
    db 0FBh
    db 011h
    dw msg_SIL_D
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIL_E:
    db 0FBh
    db 011h
    dw msg_SIL_E
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_SIS_LEN:
    db 0FBh
    db 011h
    dw msg_LIL_SIS_LEN
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_B:
    db 0FBh
    db 011h
    dw msg_LIL_B
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LIL_C:
    db 0FBh
    db 011h
    dw msg_LIL_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_D:
    db 0FBh
    db 011h
    dw msg_SIS_D
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SIS_E:
    db 0FBh
    db 011h
    dw msg_SIS_E
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NO_IRQ:
    db 0FBh
    db 011h
    dw msg_NO_IRQ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,033h,032h,051h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,033h,032h,051h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_LIS_SIL_LEN:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,053h,049h,04Ch,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_LIS_B:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,042h,00Dh,00Ah,024h
msg_LIS_C:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,053h,05Fh,043h,00Dh,00Ah,024h
msg_SIL_D:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,044h,00Dh,00Ah,024h
msg_SIL_E:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,053h,049h,04Ch,05Fh,045h,00Dh,00Ah,024h
msg_LIL_SIS_LEN:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,053h,049h,053h,05Fh,04Ch,045h,04Eh,00Dh,00Ah,024h
msg_LIL_B:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,042h,00Dh,00Ah,024h
msg_LIL_C:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Ch,049h,04Ch,05Fh,043h,00Dh,00Ah,024h
msg_SIS_D:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,044h,00Dh,00Ah,024h
msg_SIS_E:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,053h,049h,053h,05Fh,045h,00Dh,00Ah,024h
msg_NO_IRQ:
    db 041h,044h,04Ch,033h,032h,051h,020h,046h,041h,049h,04Ch,020h,04Eh,04Fh,05Fh,049h,052h,051h,00Dh,00Ah,024h
starttick:
    db 000h
