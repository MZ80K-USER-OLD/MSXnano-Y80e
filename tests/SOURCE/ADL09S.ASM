org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw setup_IX
    db 000h
setup_IX:
    db 03Eh,043h
    db 032h
    dw scratch_IX
    db 000h
    db 03Eh,083h
    db 032h
    dw scratch_IX
    db 002h
    db 0DDh,021h
    dw scratch_IX
    db 002h
    db 03Eh,0A5h
    db 052h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw shortread_IX
shortread_IX:
    db 0FBh
    db 0FEh,043h,0C2h
    dw fail_IX_S_READ
    db 0F3h,05Bh,0C3h
    dw shortwrite_IX
    db 000h
shortwrite_IX:
    db 03Eh,054h
    db 052h
    db 0DDh,077h,000h
    db 03Ah
    dw scratch_IX
    db 000h
    db 040h,0C3h
    dw shortcheck_IX
shortcheck_IX:
    db 0FBh
    db 0FEh,054h,0C2h
    dw fail_IX_S_WRITE
    db 0F3h
    db 03Eh,0A5h
    db 049h
    db 0DDh,07Eh,000h
    db 0FBh
    db 0FEh,083h,0C2h
    dw fail_IX_L_READ
    db 0F3h
    db 03Eh,094h
    db 049h
    db 0DDh,077h,000h
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw longcheck_IX
    db 000h
longcheck_IX:
    db 03Ah
    dw scratch_IX
    db 002h
    db 040h,0C3h
    dw longread_IX
longread_IX:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IX_L_WRITE
    db 03Ah
    dw scratch_IX
    db 0FEh,054h,0C2h
    dw fail_IX_S_ALIAS
    db 03Eh,065h
    db 0DDh,077h,000h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 0FEh,065h,0C2h
    dw fail_IX_Z80
    db 03Ah
    dw scratch_IX
    db 0FEh,065h,0C2h
    dw fail_IX_Z80_STORE
    db 0DDh,021h
    dw scratch_IX-127
    db 03Eh,076h
    db 0DDh,077h,07Fh
    db 03Eh,0A5h
    db 0DDh,07Eh,07Fh
    db 0FEh,076h,0C2h
    dw fail_IX_Z80_PLUS
    db 03Ah
    dw scratch_IX
    db 0FEh,076h,0C2h
    dw fail_IX_Z80_PLUS_STORE
    db 0DDh,021h
    dw scratch_IX+128
    db 03Eh,087h
    db 0DDh,077h,080h
    db 03Eh,0A5h
    db 0DDh,07Eh,080h
    db 0FEh,087h,0C2h
    dw fail_IX_Z80_MINUS
    db 03Ah
    dw scratch_IX
    db 0FEh,087h,0C2h
    dw fail_IX_Z80_MINUS_STORE
    db 0F3h,05Bh,0C3h
    dw final_IX
    db 000h
final_IX:
    db 03Ah
    dw scratch_IX
    db 002h
    db 040h,0C3h
    dw finalcheck_IX
finalcheck_IX:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IX_L_ALIAS
    db 0F3h,05Bh,0C3h
    dw setup_IY
    db 000h
setup_IY:
    db 03Eh,043h
    db 032h
    dw scratch_IY
    db 000h
    db 03Eh,083h
    db 032h
    dw scratch_IY
    db 002h
    db 0FDh,021h
    dw scratch_IY
    db 002h
    db 03Eh,0A5h
    db 052h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw shortread_IY
shortread_IY:
    db 0FBh
    db 0FEh,043h,0C2h
    dw fail_IY_S_READ
    db 0F3h,05Bh,0C3h
    dw shortwrite_IY
    db 000h
shortwrite_IY:
    db 03Eh,054h
    db 052h
    db 0FDh,077h,000h
    db 03Ah
    dw scratch_IY
    db 000h
    db 040h,0C3h
    dw shortcheck_IY
shortcheck_IY:
    db 0FBh
    db 0FEh,054h,0C2h
    dw fail_IY_S_WRITE
    db 0F3h
    db 03Eh,0A5h
    db 049h
    db 0FDh,07Eh,000h
    db 0FBh
    db 0FEh,083h,0C2h
    dw fail_IY_L_READ
    db 0F3h
    db 03Eh,094h
    db 049h
    db 0FDh,077h,000h
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw longcheck_IY
    db 000h
longcheck_IY:
    db 03Ah
    dw scratch_IY
    db 002h
    db 040h,0C3h
    dw longread_IY
longread_IY:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IY_L_WRITE
    db 03Ah
    dw scratch_IY
    db 0FEh,054h,0C2h
    dw fail_IY_S_ALIAS
    db 03Eh,065h
    db 0FDh,077h,000h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 0FEh,065h,0C2h
    dw fail_IY_Z80
    db 03Ah
    dw scratch_IY
    db 0FEh,065h,0C2h
    dw fail_IY_Z80_STORE
    db 0FDh,021h
    dw scratch_IY-127
    db 03Eh,076h
    db 0FDh,077h,07Fh
    db 03Eh,0A5h
    db 0FDh,07Eh,07Fh
    db 0FEh,076h,0C2h
    dw fail_IY_Z80_PLUS
    db 03Ah
    dw scratch_IY
    db 0FEh,076h,0C2h
    dw fail_IY_Z80_PLUS_STORE
    db 0FDh,021h
    dw scratch_IY+128
    db 03Eh,087h
    db 0FDh,077h,080h
    db 03Eh,0A5h
    db 0FDh,07Eh,080h
    db 0FEh,087h,0C2h
    dw fail_IY_Z80_MINUS
    db 03Ah
    dw scratch_IY
    db 0FEh,087h,0C2h
    dw fail_IY_Z80_MINUS_STORE
    db 0F3h,05Bh,0C3h
    dw final_IY
    db 000h
final_IY:
    db 03Ah
    dw scratch_IY
    db 002h
    db 040h,0C3h
    dw finalcheck_IY
finalcheck_IY:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IY_L_ALIAS
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_S_READ:
    db 011h
    dw msg_IX_S_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_S_WRITE:
    db 011h
    dw msg_IX_S_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_L_READ:
    db 011h
    dw msg_IX_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_L_WRITE:
    db 011h
    dw msg_IX_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_S_ALIAS:
    db 011h
    dw msg_IX_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80:
    db 011h
    dw msg_IX_Z80
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_STORE:
    db 011h
    dw msg_IX_Z80_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_PLUS:
    db 011h
    dw msg_IX_Z80_PLUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_PLUS_STORE:
    db 011h
    dw msg_IX_Z80_PLUS_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_MINUS:
    db 011h
    dw msg_IX_Z80_MINUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_MINUS_STORE:
    db 011h
    dw msg_IX_Z80_MINUS_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_L_ALIAS:
    db 011h
    dw msg_IX_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_S_READ:
    db 011h
    dw msg_IY_S_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_S_WRITE:
    db 011h
    dw msg_IY_S_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_L_READ:
    db 011h
    dw msg_IY_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_L_WRITE:
    db 011h
    dw msg_IY_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_S_ALIAS:
    db 011h
    dw msg_IY_S_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80:
    db 011h
    dw msg_IY_Z80
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_STORE:
    db 011h
    dw msg_IY_Z80_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_PLUS:
    db 011h
    dw msg_IY_Z80_PLUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_PLUS_STORE:
    db 011h
    dw msg_IY_Z80_PLUS_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_MINUS:
    db 011h
    dw msg_IY_Z80_MINUS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_MINUS_STORE:
    db 011h
    dw msg_IY_Z80_MINUS_STORE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_L_ALIAS:
    db 011h
    dw msg_IY_L_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,030h,039h,053h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,030h,039h,053h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_IX_S_READ:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_S_WRITE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_L_READ:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_L_WRITE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_S_ALIAS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_Z80:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,00Dh,00Ah,024h
msg_IX_Z80_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IX_Z80_PLUS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,050h,04Ch,055h,053h,00Dh,00Ah,024h
msg_IX_Z80_PLUS_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,050h,04Ch,055h,053h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IX_Z80_MINUS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,04Dh,049h,04Eh,055h,053h,00Dh,00Ah,024h
msg_IX_Z80_MINUS_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IX_L_ALIAS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_S_READ:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_S_WRITE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_L_READ:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_L_WRITE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_S_ALIAS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_Z80:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,00Dh,00Ah,024h
msg_IY_Z80_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IY_Z80_PLUS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,050h,04Ch,055h,053h,00Dh,00Ah,024h
msg_IY_Z80_PLUS_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,050h,04Ch,055h,053h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IY_Z80_MINUS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,04Dh,049h,04Eh,055h,053h,00Dh,00Ah,024h
msg_IY_Z80_MINUS_STORE:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,053h,054h,04Fh,052h,045h,00Dh,00Ah,024h
msg_IY_L_ALIAS:
    db 041h,044h,04Ch,030h,039h,053h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
scratch_IX:
    db 000h
scratch_IY:
    db 000h
