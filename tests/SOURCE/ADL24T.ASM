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
; ZERO
    db 03Eh,0F0h
    db 032h
    dw scratch
    db 000h
    db 03Eh,00Fh
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 03Eh,0F0h
    db 037h,0EDh,034h
    db 040h,0C3h
    dw check1
check1:
    db 0C2h
    dw fail_ZERO_Z
    db 0DAh
    dw fail_ZERO_C
    db 0FAh
    dw fail_ZERO_S
    db 0FEh,0F0h,0C2h
    dw fail_ZERO_A
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; NZ
    db 03Eh,000h
    db 032h
    dw scratch
    db 000h
    db 03Eh,080h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 03Eh,080h
    db 037h,0EDh,034h
    db 040h,0C3h
    dw check2
check2:
    db 0CAh
    dw fail_NZ_Z
    db 0DAh
    dw fail_NZ_C
    db 0F2h
    dw fail_NZ_S
    db 0FEh,080h,0C2h
    dw fail_NZ_A
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; SHORT
    db 03Eh,000h
    db 032h
    dw scratch
    db 000h
    db 03Eh,0FFh
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 03Eh,0FFh
    db 052h,0EDh,034h
    db 040h,0C3h
    dw check3
check3:
    db 0C2h
    dw fail_SHORT_Z
    db 0FEh,0FFh,0C2h
    dw fail_SHORT_A
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; LONG
    db 03Eh,0FFh
    db 032h
    dw scratch
    db 000h
    db 03Eh,000h
    db 032h
    dw scratch
    db 002h
    db 021h
    dw scratch
    db 002h
    db 040h,0C3h
    dw check4
check4:
    db 03Eh,0FFh
    db 049h,0EDh,034h
    db 0C2h
    dw fail_LONG_Z
    db 0FEh,0FFh,0C2h
    dw fail_LONG_A
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_Z:
    db 0FBh
    db 011h
    dw msg_ZERO_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_C:
    db 0FBh
    db 011h
    dw msg_ZERO_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_S:
    db 0FBh
    db 011h
    dw msg_ZERO_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_A:
    db 0FBh
    db 011h
    dw msg_ZERO_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_Z:
    db 0FBh
    db 011h
    dw msg_NZ_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_C:
    db 0FBh
    db 011h
    dw msg_NZ_C
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_S:
    db 0FBh
    db 011h
    dw msg_NZ_S
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_A:
    db 0FBh
    db 011h
    dw msg_NZ_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SHORT_Z:
    db 0FBh
    db 011h
    dw msg_SHORT_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SHORT_A:
    db 0FBh
    db 011h
    dw msg_SHORT_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LONG_Z:
    db 0FBh
    db 011h
    dw msg_LONG_Z
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LONG_A:
    db 0FBh
    db 011h
    dw msg_LONG_A
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,034h,054h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,034h,054h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_ZERO_Z:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,05Ah,00Dh,00Ah,024h
msg_ZERO_C:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,043h,00Dh,00Ah,024h
msg_ZERO_S:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,053h,00Dh,00Ah,024h
msg_ZERO_A:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,041h,00Dh,00Ah,024h
msg_NZ_Z:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,05Ah,00Dh,00Ah,024h
msg_NZ_C:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,043h,00Dh,00Ah,024h
msg_NZ_S:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,053h,00Dh,00Ah,024h
msg_NZ_A:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,041h,00Dh,00Ah,024h
msg_SHORT_Z:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,053h,048h,04Fh,052h,054h,05Fh,05Ah,00Dh,00Ah,024h
msg_SHORT_A:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,053h,048h,04Fh,052h,054h,05Fh,041h,00Dh,00Ah,024h
msg_LONG_Z:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Ch,04Fh,04Eh,047h,05Fh,05Ah,00Dh,00Ah,024h
msg_LONG_A:
    db 041h,044h,04Ch,032h,034h,054h,020h,046h,041h,049h,04Ch,020h,04Ch,04Fh,04Eh,047h,05Fh,041h,00Dh,00Ah,024h
scratch:
    db 000h
