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
; SAVE_I
    db 0EDh,0D7h
    db 022h
    dw saved_i
    db 000h
    db 021h,012h,0A7h,033h
    db 0EDh,0C7h
    db 021h,000h,000h,088h
    db 0EDh,0D7h
    db 022h
    dw snap
    db 000h
    db 021h,000h,000h,033h
    db 0EDh,0C7h
    db 021h,000h,000h,088h
    db 0EDh,0D7h
    db 022h
    dw snap+3
    db 000h
    db 021h,0FFh,0FFh,033h
    db 0EDh,0C7h
    db 021h,000h,000h,088h
    db 0EDh,0D7h
    db 022h
    dw snap+6
    db 000h
    db 021h,039h,05Ah,033h
    db 0EDh,0C7h
    db 021h,000h,000h,088h
    db 0EDh,0D7h
    db 022h
    dw snap+9
    db 000h
    db 03Eh,0C5h
    db 0EDh,047h,0EDh,057h
    db 032h
    dw low
    db 000h
    db 0EDh,0D7h
    db 022h
    dw after_low
    db 000h
    db 040h,0C3h
    dw check1
check1:
    db 021h,06Bh,029h,0EDh,0C7h,021h,000h,000h,0EDh,0D7h,022h
    dw short_i
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; RESTORE_I
    db 02Ah
    dw saved_i
    db 000h
    db 0EDh,0C7h
    db 040h,0C3h
    dw check2
check2:
    db 03Ah
    dw snap
    db 0FEh,012h,0C2h
    dw fail_I0_0
    db 03Ah
    dw snap+1
    db 0FEh,0A7h,0C2h
    dw fail_I0_1
    db 03Ah
    dw snap+3
    db 0FEh,000h,0C2h
    dw fail_I1_0
    db 03Ah
    dw snap+4
    db 0FEh,000h,0C2h
    dw fail_I1_1
    db 03Ah
    dw snap+6
    db 0FEh,0FFh,0C2h
    dw fail_I2_0
    db 03Ah
    dw snap+7
    db 0FEh,0FFh,0C2h
    dw fail_I2_1
    db 03Ah
    dw snap+9
    db 0FEh,039h,0C2h
    dw fail_I3_0
    db 03Ah
    dw snap+10
    db 0FEh,05Ah,0C2h
    dw fail_I3_1
    db 03Ah
    dw low
    db 0FEh,0C5h,0C2h
    dw fail_LD_A_I0
    db 03Ah
    dw after_low
    db 0FEh,0C5h,0C2h
    dw fail_LD_I_A0
    db 03Ah
    dw short_i
    db 0FEh,06Bh,0C2h
    dw fail_SHORT_I0
    db 03Ah
    dw short_i+1
    db 0FEh,029h,0C2h
    dw fail_SHORT_I1
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I0_0:
    db 0FBh
    db 011h
    dw msg_I0_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I0_1:
    db 0FBh
    db 011h
    dw msg_I0_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I1_0:
    db 0FBh
    db 011h
    dw msg_I1_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I1_1:
    db 0FBh
    db 011h
    dw msg_I1_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I2_0:
    db 0FBh
    db 011h
    dw msg_I2_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I2_1:
    db 0FBh
    db 011h
    dw msg_I2_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I3_0:
    db 0FBh
    db 011h
    dw msg_I3_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_I3_1:
    db 0FBh
    db 011h
    dw msg_I3_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LD_A_I0:
    db 0FBh
    db 011h
    dw msg_LD_A_I0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_LD_I_A0:
    db 0FBh
    db 011h
    dw msg_LD_I_A0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SHORT_I0:
    db 0FBh
    db 011h
    dw msg_SHORT_I0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_SHORT_I1:
    db 0FBh
    db 011h
    dw msg_SHORT_I1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,037h,049h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,037h,049h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_I0_0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,030h,05Fh,030h,00Dh,00Ah,024h
msg_I0_1:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,030h,05Fh,031h,00Dh,00Ah,024h
msg_I1_0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,031h,05Fh,030h,00Dh,00Ah,024h
msg_I1_1:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,031h,05Fh,031h,00Dh,00Ah,024h
msg_I2_0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,032h,05Fh,030h,00Dh,00Ah,024h
msg_I2_1:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,032h,05Fh,031h,00Dh,00Ah,024h
msg_I3_0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,033h,05Fh,030h,00Dh,00Ah,024h
msg_I3_1:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,049h,033h,05Fh,031h,00Dh,00Ah,024h
msg_LD_A_I0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,05Fh,041h,05Fh,049h,030h,00Dh,00Ah,024h
msg_LD_I_A0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,04Ch,044h,05Fh,049h,05Fh,041h,030h,00Dh,00Ah,024h
msg_SHORT_I0:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,053h,048h,04Fh,052h,054h,05Fh,049h,030h,00Dh,00Ah,024h
msg_SHORT_I1:
    db 041h,044h,04Ch,032h,037h,049h,020h,046h,041h,049h,04Ch,020h,053h,048h,04Fh,052h,054h,05Fh,049h,031h,00Dh,00Ah,024h
saved_i:
    db 000h,000h,000h
snap:
    db 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h
low:
    db 000h
after_low:
    db 000h,000h,000h
short_i:
    db 000h,000h
