org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw setup_HL
    db 000h
setup_HL:
    db 03Eh,043h
    db 032h
    dw scratch_HL
    db 000h
    db 03Eh,083h
    db 032h
    dw scratch_HL
    db 002h
    db 021h
    dw scratch_HL
    db 002h
    db 052h
    db 046h
    db 040h,0C3h
    dw sread_HL
sread_HL:
    db 0FBh
    db 078h
    db 0FEh,043h,0C2h
    dw fail_HL_S_READ
    db 0F3h,05Bh,0C3h
    dw swrite_HL
    db 000h
swrite_HL:
    db 00Eh,054h
    db 052h
    db 071h
    db 03Ah
    dw scratch_HL
    db 000h
    db 040h,0C3h
    dw sc_HL
sc_HL:
    db 0FBh
    db 0FEh,054h,0C2h
    dw fail_HL_S_WRITE
    db 0F3h,05Bh,0C3h
    dw simm_HL
    db 000h
simm_HL:
    db 052h
    db 036h
    db 065h
    db 03Ah
    dw scratch_HL
    db 000h
    db 040h,0C3h
    dw sic_HL
sic_HL:
    db 0FBh
    db 0FEh,065h,0C2h
    dw fail_HL_S_IMM
    db 049h
    db 046h
    db 078h
    db 0FEh,083h,0C2h
    dw fail_HL_L_READ
    db 00Eh,094h
    db 049h
    db 071h
    db 0F3h,05Bh,0C3h
    dw lwrite_HL
    db 000h
lwrite_HL:
    db 03Ah
    dw scratch_HL
    db 002h
    db 040h,0C3h
    dw lwc_HL
lwc_HL:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_HL_L_WRITE
    db 049h
    db 036h
    db 0A6h
    db 0F3h,05Bh,0C3h
    dw limm_HL
    db 000h
limm_HL:
    db 03Ah
    dw scratch_HL
    db 002h
    db 040h,0C3h
    dw lic_HL
lic_HL:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_HL_L_IMM
    db 046h
    db 078h
    db 0FEh,065h,0C2h
    dw fail_HL_Z80_READ
    db 00Eh,076h
    db 071h
    db 03Ah
    dw scratch_HL
    db 0FEh,076h,0C2h
    dw fail_HL_Z80_WRITE
    db 036h
    db 087h
    db 03Ah
    dw scratch_HL
    db 0FEh,087h,0C2h
    dw fail_HL_Z80_IMM
    db 0F3h,05Bh,0C3h
    dw alias_HL
    db 000h
alias_HL:
    db 03Ah
    dw scratch_HL
    db 002h
    db 040h,0C3h
    dw aliasc_HL
aliasc_HL:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_HL_ALIAS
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
    db 0DDh
    db 021h
    dw scratch_IX-3
    db 002h
    db 052h
    db 0DDh
    db 046h
    db 003h
    db 040h,0C3h
    dw sread_IX
sread_IX:
    db 0FBh
    db 078h
    db 0FEh,043h,0C2h
    dw fail_IX_S_READ
    db 0F3h,05Bh,0C3h
    dw swrite_IX
    db 000h
swrite_IX:
    db 00Eh,054h
    db 052h
    db 0DDh
    db 071h
    db 003h
    db 03Ah
    dw scratch_IX
    db 000h
    db 040h,0C3h
    dw sc_IX
sc_IX:
    db 0FBh
    db 0FEh,054h,0C2h
    dw fail_IX_S_WRITE
    db 0F3h,05Bh,0C3h
    dw simm_IX
    db 000h
simm_IX:
    db 052h
    db 0DDh
    db 036h
    db 003h
    db 065h
    db 03Ah
    dw scratch_IX
    db 000h
    db 040h,0C3h
    dw sic_IX
sic_IX:
    db 0FBh
    db 0FEh,065h,0C2h
    dw fail_IX_S_IMM
    db 049h
    db 0DDh
    db 046h
    db 003h
    db 078h
    db 0FEh,083h,0C2h
    dw fail_IX_L_READ
    db 00Eh,094h
    db 049h
    db 0DDh
    db 071h
    db 003h
    db 0F3h,05Bh,0C3h
    dw lwrite_IX
    db 000h
lwrite_IX:
    db 03Ah
    dw scratch_IX
    db 002h
    db 040h,0C3h
    dw lwc_IX
lwc_IX:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IX_L_WRITE
    db 049h
    db 0DDh
    db 036h
    db 003h
    db 0A6h
    db 0F3h,05Bh,0C3h
    dw limm_IX
    db 000h
limm_IX:
    db 03Ah
    dw scratch_IX
    db 002h
    db 040h,0C3h
    dw lic_IX
lic_IX:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_IX_L_IMM
    db 0DDh
    db 046h
    db 003h
    db 078h
    db 0FEh,065h,0C2h
    dw fail_IX_Z80_READ
    db 00Eh,076h
    db 0DDh
    db 071h
    db 003h
    db 03Ah
    dw scratch_IX
    db 0FEh,076h,0C2h
    dw fail_IX_Z80_WRITE
    db 0DDh
    db 036h
    db 003h
    db 087h
    db 03Ah
    dw scratch_IX
    db 0FEh,087h,0C2h
    dw fail_IX_Z80_IMM
    db 0F3h,05Bh,0C3h
    dw alias_IX
    db 000h
alias_IX:
    db 03Ah
    dw scratch_IX
    db 002h
    db 040h,0C3h
    dw aliasc_IX
aliasc_IX:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_IX_ALIAS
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
    db 0FDh
    db 021h
    dw scratch_IY+3
    db 002h
    db 052h
    db 0FDh
    db 046h
    db 0FDh
    db 040h,0C3h
    dw sread_IY
sread_IY:
    db 0FBh
    db 078h
    db 0FEh,043h,0C2h
    dw fail_IY_S_READ
    db 0F3h,05Bh,0C3h
    dw swrite_IY
    db 000h
swrite_IY:
    db 00Eh,054h
    db 052h
    db 0FDh
    db 071h
    db 0FDh
    db 03Ah
    dw scratch_IY
    db 000h
    db 040h,0C3h
    dw sc_IY
sc_IY:
    db 0FBh
    db 0FEh,054h,0C2h
    dw fail_IY_S_WRITE
    db 0F3h,05Bh,0C3h
    dw simm_IY
    db 000h
simm_IY:
    db 052h
    db 0FDh
    db 036h
    db 0FDh
    db 065h
    db 03Ah
    dw scratch_IY
    db 000h
    db 040h,0C3h
    dw sic_IY
sic_IY:
    db 0FBh
    db 0FEh,065h,0C2h
    dw fail_IY_S_IMM
    db 049h
    db 0FDh
    db 046h
    db 0FDh
    db 078h
    db 0FEh,083h,0C2h
    dw fail_IY_L_READ
    db 00Eh,094h
    db 049h
    db 0FDh
    db 071h
    db 0FDh
    db 0F3h,05Bh,0C3h
    dw lwrite_IY
    db 000h
lwrite_IY:
    db 03Ah
    dw scratch_IY
    db 002h
    db 040h,0C3h
    dw lwc_IY
lwc_IY:
    db 0FBh
    db 0FEh,094h,0C2h
    dw fail_IY_L_WRITE
    db 049h
    db 0FDh
    db 036h
    db 0FDh
    db 0A6h
    db 0F3h,05Bh,0C3h
    dw limm_IY
    db 000h
limm_IY:
    db 03Ah
    dw scratch_IY
    db 002h
    db 040h,0C3h
    dw lic_IY
lic_IY:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_IY_L_IMM
    db 0FDh
    db 046h
    db 0FDh
    db 078h
    db 0FEh,065h,0C2h
    dw fail_IY_Z80_READ
    db 00Eh,076h
    db 0FDh
    db 071h
    db 0FDh
    db 03Ah
    dw scratch_IY
    db 0FEh,076h,0C2h
    dw fail_IY_Z80_WRITE
    db 0FDh
    db 036h
    db 0FDh
    db 087h
    db 03Ah
    dw scratch_IY
    db 0FEh,087h,0C2h
    dw fail_IY_Z80_IMM
    db 0F3h,05Bh,0C3h
    dw alias_IY
    db 000h
alias_IY:
    db 03Ah
    dw scratch_IY
    db 002h
    db 040h,0C3h
    dw aliasc_IY
aliasc_IY:
    db 0FBh
    db 0FEh,0A6h,0C2h
    dw fail_IY_ALIAS
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_S_READ:
    db 011h
    dw msg_HL_S_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_S_WRITE:
    db 011h
    dw msg_HL_S_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_S_IMM:
    db 011h
    dw msg_HL_S_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_L_READ:
    db 011h
    dw msg_HL_L_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_L_WRITE:
    db 011h
    dw msg_HL_L_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_L_IMM:
    db 011h
    dw msg_HL_L_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z80_READ:
    db 011h
    dw msg_HL_Z80_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z80_WRITE:
    db 011h
    dw msg_HL_Z80_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_Z80_IMM:
    db 011h
    dw msg_HL_Z80_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_HL_ALIAS:
    db 011h
    dw msg_HL_ALIAS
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
fail_IX_S_IMM:
    db 011h
    dw msg_IX_S_IMM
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
fail_IX_L_IMM:
    db 011h
    dw msg_IX_L_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_READ:
    db 011h
    dw msg_IX_Z80_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_WRITE:
    db 011h
    dw msg_IX_Z80_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_Z80_IMM:
    db 011h
    dw msg_IX_Z80_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ALIAS:
    db 011h
    dw msg_IX_ALIAS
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
fail_IY_S_IMM:
    db 011h
    dw msg_IY_S_IMM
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
fail_IY_L_IMM:
    db 011h
    dw msg_IY_L_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_READ:
    db 011h
    dw msg_IY_Z80_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_WRITE:
    db 011h
    dw msg_IY_Z80_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_Z80_IMM:
    db 011h
    dw msg_IY_Z80_IMM
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ALIAS:
    db 011h
    dw msg_IY_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_HL_S_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_S_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_S_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,053h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_HL_L_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_L_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_L_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,04Ch,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_HL_Z80_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,038h,030h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_HL_Z80_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,038h,030h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_HL_Z80_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,05Ah,038h,030h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_HL_ALIAS:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,048h,04Ch,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_S_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_S_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_S_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,053h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IX_L_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_L_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_L_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Ch,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IX_Z80_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_Z80_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_Z80_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,038h,030h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IX_ALIAS:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_S_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_S_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_S_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,053h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IY_L_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_L_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_L_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Ch,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IY_Z80_READ:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_Z80_WRITE:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_Z80_IMM:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,038h,030h,05Fh,049h,04Dh,04Dh,00Dh,00Ah,024h
msg_IY_ALIAS:
    db 04Ch,044h,038h,057h,049h,044h,054h,048h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
scratch_HL:
    db 000h
scratch_IX:
    db 000h
scratch_IY:
    db 000h
