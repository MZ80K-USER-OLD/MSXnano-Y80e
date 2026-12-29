org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h
; IM1 JIFFY poll, fixed interrupt data FF -> RST38
    db 0F3h,0EDh,056h
    db 03Ah,09Eh,0FCh,057h
    db 001h,0FFh,0FFh,0FBh
poll_IM1:
    db 03Ah,09Eh,0FCh,0BAh,0C2h
    dw tick_IM1
    db 00Bh,078h,0B1h,0C2h
    dw poll_IM1
    db 0F3h,0EDh,056h,0FBh,0C3h
    dw fail_IM1_NO_IRQ
tick_IM1:
    db 0F3h,0EDh,056h,0FBh
; IM0 JIFFY poll, fixed interrupt data FF -> RST38
    db 0F3h,0EDh,046h
    db 03Ah,09Eh,0FCh,057h
    db 001h,0FFh,0FFh,0FBh
poll_IM0:
    db 03Ah,09Eh,0FCh,0BAh,0C2h
    dw tick_IM0
    db 00Bh,078h,0B1h,0C2h
    dw poll_IM0
    db 0F3h,0EDh,056h,0FBh,0C3h
    dw fail_IM0_NO_IRQ
tick_IM0:
    db 0F3h,0EDh,056h,0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IM1_NO_IRQ:
    db 011h
    dw msg_IM1_NO_IRQ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IM0_NO_IRQ:
    db 011h
    dw msg_IM0_NO_IRQ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,039h,049h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,039h,049h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_IM1_NO_IRQ:
    db 041h,044h,04Ch,032h,039h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Dh,031h,05Fh,04Eh,04Fh,05Fh,049h,052h,051h,00Dh,00Ah,024h
msg_IM0_NO_IRQ:
    db 041h,044h,04Ch,032h,039h,049h,020h,046h,041h,049h,04Ch,020h,049h,04Dh,030h,05Fh,04Eh,04Fh,05Fh,049h,052h,051h,00Dh,00Ah,024h
