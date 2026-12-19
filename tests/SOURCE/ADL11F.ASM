org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; ZERO
    db 021h,0FFh,0FFh,0FFh
    db 001h,000h,000h,000h
    db 037h,0EDh,04Ah,022h,000h,080h,004h
    db 040h,0C3h
    dw flags_ZERO
flags_ZERO:
    db 0C2h
    dw fail_ZERO_FLAG0
    db 0D2h
    dw fail_ZERO_FLAG1
    db 0FAh
    dw fail_ZERO_FLAG2
    db 0EAh
    dw fail_ZERO_FLAG3
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; ZERO_RESULT
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,000h,0C2h
    dw fail_ZERO_LO
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; ZERO_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,000h,0C2h
    dw fail_ZERO_HI
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; ZERO_U
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,000h,0C2h
    dw fail_ZERO_U
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; POSOV
    db 021h,0FFh,0FFh,07Fh
    db 001h,000h,000h,000h
    db 037h,0EDh,04Ah,022h,000h,080h,004h
    db 040h,0C3h
    dw flags_POSOV
flags_POSOV:
    db 0CAh
    dw fail_POSOV_FLAG0
    db 0DAh
    dw fail_POSOV_FLAG1
    db 0F2h
    dw fail_POSOV_FLAG2
    db 0E2h
    dw fail_POSOV_FLAG3
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; POSOV_RESULT
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,000h,0C2h
    dw fail_POSOV_LO
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; POSOV_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,000h,0C2h
    dw fail_POSOV_HI
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; POSOV_U
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,080h,0C2h
    dw fail_POSOV_U
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; NEGOV
    db 021h,000h,000h,080h
    db 001h,000h,000h,000h
    db 037h,0EDh,042h,022h,000h,080h,004h
    db 040h,0C3h
    dw flags_NEGOV
flags_NEGOV:
    db 0CAh
    dw fail_NEGOV_FLAG0
    db 0DAh
    dw fail_NEGOV_FLAG1
    db 0FAh
    dw fail_NEGOV_FLAG2
    db 0E2h
    dw fail_NEGOV_FLAG3
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; NEGOV_RESULT
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,0FFh,0C2h
    dw fail_NEGOV_LO
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; NEGOV_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,0FFh,0C2h
    dw fail_NEGOV_HI
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; NEGOV_U
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,07Fh,0C2h
    dw fail_NEGOV_U
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; BORROW
    db 021h,000h,000h,000h
    db 001h,000h,000h,000h
    db 037h,0EDh,042h,022h,000h,080h,004h
    db 040h,0C3h
    dw flags_BORROW
flags_BORROW:
    db 0CAh
    dw fail_BORROW_FLAG0
    db 0D2h
    dw fail_BORROW_FLAG1
    db 0F2h
    dw fail_BORROW_FLAG2
    db 0EAh
    dw fail_BORROW_FLAG3
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; BORROW_RESULT
    db 03Eh,0A5h
    db 03Ah,000h,080h,004h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,0FFh,0C2h
    dw fail_BORROW_LO
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; BORROW_HI
    db 03Eh,0A5h
    db 03Ah,001h,080h,004h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,0FFh,0C2h
    dw fail_BORROW_HI
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; BORROW_U
    db 03Eh,0A5h
    db 03Ah,002h,080h,004h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,0FFh,0C2h
    dw fail_BORROW_U
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_FLAG0:
    db 0FBh
    db 011h
    dw msg_ZERO_FLAG0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_FLAG1:
    db 0FBh
    db 011h
    dw msg_ZERO_FLAG1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_FLAG2:
    db 0FBh
    db 011h
    dw msg_ZERO_FLAG2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_FLAG3:
    db 0FBh
    db 011h
    dw msg_ZERO_FLAG3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_LO:
    db 0FBh
    db 011h
    dw msg_ZERO_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_HI:
    db 0FBh
    db 011h
    dw msg_ZERO_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ZERO_U:
    db 0FBh
    db 011h
    dw msg_ZERO_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_FLAG0:
    db 0FBh
    db 011h
    dw msg_POSOV_FLAG0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_FLAG1:
    db 0FBh
    db 011h
    dw msg_POSOV_FLAG1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_FLAG2:
    db 0FBh
    db 011h
    dw msg_POSOV_FLAG2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_FLAG3:
    db 0FBh
    db 011h
    dw msg_POSOV_FLAG3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_LO:
    db 0FBh
    db 011h
    dw msg_POSOV_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_HI:
    db 0FBh
    db 011h
    dw msg_POSOV_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_POSOV_U:
    db 0FBh
    db 011h
    dw msg_POSOV_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_FLAG0:
    db 0FBh
    db 011h
    dw msg_NEGOV_FLAG0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_FLAG1:
    db 0FBh
    db 011h
    dw msg_NEGOV_FLAG1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_FLAG2:
    db 0FBh
    db 011h
    dw msg_NEGOV_FLAG2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_FLAG3:
    db 0FBh
    db 011h
    dw msg_NEGOV_FLAG3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_LO:
    db 0FBh
    db 011h
    dw msg_NEGOV_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_HI:
    db 0FBh
    db 011h
    dw msg_NEGOV_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NEGOV_U:
    db 0FBh
    db 011h
    dw msg_NEGOV_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_FLAG0:
    db 0FBh
    db 011h
    dw msg_BORROW_FLAG0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_FLAG1:
    db 0FBh
    db 011h
    dw msg_BORROW_FLAG1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_FLAG2:
    db 0FBh
    db 011h
    dw msg_BORROW_FLAG2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_FLAG3:
    db 0FBh
    db 011h
    dw msg_BORROW_FLAG3
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_LO:
    db 0FBh
    db 011h
    dw msg_BORROW_LO
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_HI:
    db 0FBh
    db 011h
    dw msg_BORROW_HI
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BORROW_U:
    db 0FBh
    db 011h
    dw msg_BORROW_U
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,031h,031h,046h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,031h,031h,046h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_ZERO_FLAG0:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,046h,04Ch,041h,047h,030h,00Dh,00Ah,024h
msg_ZERO_FLAG1:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,046h,04Ch,041h,047h,031h,00Dh,00Ah,024h
msg_ZERO_FLAG2:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,046h,04Ch,041h,047h,032h,00Dh,00Ah,024h
msg_ZERO_FLAG3:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,046h,04Ch,041h,047h,033h,00Dh,00Ah,024h
msg_ZERO_LO:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_ZERO_HI:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,048h,049h,00Dh,00Ah,024h
msg_ZERO_U:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,05Ah,045h,052h,04Fh,05Fh,055h,00Dh,00Ah,024h
msg_POSOV_FLAG0:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,046h,04Ch,041h,047h,030h,00Dh,00Ah,024h
msg_POSOV_FLAG1:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,046h,04Ch,041h,047h,031h,00Dh,00Ah,024h
msg_POSOV_FLAG2:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,046h,04Ch,041h,047h,032h,00Dh,00Ah,024h
msg_POSOV_FLAG3:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,046h,04Ch,041h,047h,033h,00Dh,00Ah,024h
msg_POSOV_LO:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_POSOV_HI:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,048h,049h,00Dh,00Ah,024h
msg_POSOV_U:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,050h,04Fh,053h,04Fh,056h,05Fh,055h,00Dh,00Ah,024h
msg_NEGOV_FLAG0:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,046h,04Ch,041h,047h,030h,00Dh,00Ah,024h
msg_NEGOV_FLAG1:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,046h,04Ch,041h,047h,031h,00Dh,00Ah,024h
msg_NEGOV_FLAG2:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,046h,04Ch,041h,047h,032h,00Dh,00Ah,024h
msg_NEGOV_FLAG3:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,046h,04Ch,041h,047h,033h,00Dh,00Ah,024h
msg_NEGOV_LO:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_NEGOV_HI:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,048h,049h,00Dh,00Ah,024h
msg_NEGOV_U:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,04Eh,045h,047h,04Fh,056h,05Fh,055h,00Dh,00Ah,024h
msg_BORROW_FLAG0:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,046h,04Ch,041h,047h,030h,00Dh,00Ah,024h
msg_BORROW_FLAG1:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,046h,04Ch,041h,047h,031h,00Dh,00Ah,024h
msg_BORROW_FLAG2:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,046h,04Ch,041h,047h,032h,00Dh,00Ah,024h
msg_BORROW_FLAG3:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,046h,04Ch,041h,047h,033h,00Dh,00Ah,024h
msg_BORROW_LO:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,04Ch,04Fh,00Dh,00Ah,024h
msg_BORROW_HI:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,048h,049h,00Dh,00Ah,024h
msg_BORROW_U:
    db 041h,044h,04Ch,031h,031h,046h,020h,046h,041h,049h,04Ch,020h,042h,04Fh,052h,052h,04Fh,057h,05Fh,055h,00Dh,00Ah,024h
