org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw step1
    db 000h
step1:
; RST_00
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,000h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,060h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,001h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,002h
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0C7h
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_00
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_00
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_00
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_00
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_00:
    db 0FEh,060h,0C2h
    dw fail_RST_00
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; RST_00_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check2
check2:
    db 0FEh,025h,0C2h
    dw fail_RST_00_RET0
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; RST_00_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check3
check3:
    db 0FEh,080h,0C2h
    dw fail_RST_00_RET1
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; RST_00_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check4
check4:
    db 0FEh,001h,0C2h
    dw fail_RST_00_RET2
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; RST_08
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,008h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,061h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,009h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,00Ah
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0CFh
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_08
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_08
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_08
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_08
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_08:
    db 0FEh,061h,0C2h
    dw fail_RST_08
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; RST_08_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check6
check6:
    db 0FEh,025h,0C2h
    dw fail_RST_08_RET0
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; RST_08_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check7
check7:
    db 0FEh,080h,0C2h
    dw fail_RST_08_RET1
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; RST_08_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check8
check8:
    db 0FEh,001h,0C2h
    dw fail_RST_08_RET2
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; RST_10
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,010h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,062h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,011h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,012h
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0D7h
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_10
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_10
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_10
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_10
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_10:
    db 0FEh,062h,0C2h
    dw fail_RST_10
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; RST_10_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check10
check10:
    db 0FEh,025h,0C2h
    dw fail_RST_10_RET0
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; RST_10_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check11
check11:
    db 0FEh,080h,0C2h
    dw fail_RST_10_RET1
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; RST_10_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check12
check12:
    db 0FEh,001h,0C2h
    dw fail_RST_10_RET2
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; RST_18
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,018h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,063h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,019h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,01Ah
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0DFh
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_18
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_18
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_18
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_18
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_18:
    db 0FEh,063h,0C2h
    dw fail_RST_18
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; RST_18_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check14
check14:
    db 0FEh,025h,0C2h
    dw fail_RST_18_RET0
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; RST_18_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check15
check15:
    db 0FEh,080h,0C2h
    dw fail_RST_18_RET1
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; RST_18_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check16
check16:
    db 0FEh,001h,0C2h
    dw fail_RST_18_RET2
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; RST_20
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,020h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,064h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,021h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,022h
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0E7h
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_20
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_20
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_20
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_20
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_20:
    db 0FEh,064h,0C2h
    dw fail_RST_20
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; RST_20_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check18
check18:
    db 0FEh,025h,0C2h
    dw fail_RST_20_RET0
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; RST_20_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check19
check19:
    db 0FEh,080h,0C2h
    dw fail_RST_20_RET1
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; RST_20_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check20
check20:
    db 0FEh,001h,0C2h
    dw fail_RST_20_RET2
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; RST_28
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,028h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,065h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,029h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,02Ah
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0EFh
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_28
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_28
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_28
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_28
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_28:
    db 0FEh,065h,0C2h
    dw fail_RST_28
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; RST_28_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check22
check22:
    db 0FEh,025h,0C2h
    dw fail_RST_28_RET0
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; RST_28_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check23
check23:
    db 0FEh,080h,0C2h
    dw fail_RST_28_RET1
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; RST_28_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check24
check24:
    db 0FEh,001h,0C2h
    dw fail_RST_28_RET2
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; RST_30
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,030h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,066h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,031h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,032h
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0F7h
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_30
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_30
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_30
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_30
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_30:
    db 0FEh,066h,0C2h
    dw fail_RST_30
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; RST_30_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check26
check26:
    db 0FEh,025h,0C2h
    dw fail_RST_30_RET0
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; RST_30_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check27
check27:
    db 0FEh,080h,0C2h
    dw fail_RST_30_RET1
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; RST_30_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check28
check28:
    db 0FEh,001h,0C2h
    dw fail_RST_30_RET2
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; RST_38
    db 03Eh,031h
    db 032h,000h,080h,001h
    db 03Eh,002h
    db 032h,001h,080h,001h
    db 03Eh,000h
    db 032h,002h,080h,001h
    db 03Eh,003h
    db 032h,003h,080h,001h
    db 03Eh,03Eh
    db 032h,004h,080h,001h
    db 03Eh,0FFh
    db 032h,005h,080h,001h
    db 03Eh,0EDh
    db 032h,006h,080h,001h
    db 03Eh,06Dh
    db 032h,007h,080h,001h
    db 03Eh,0EDh
    db 032h,008h,080h,001h
    db 03Eh,06Eh
    db 032h,009h,080h,001h
    db 03Eh,0FEh
    db 032h,00Ah,080h,001h
    db 03Eh,0FFh
    db 032h,00Bh,080h,001h
    db 03Eh,0C2h
    db 032h,00Ch,080h,001h
    db 03Eh,060h
    db 032h,00Dh,080h,001h
    db 03Eh,080h
    db 032h,00Eh,080h,001h
    db 03Eh,001h
    db 032h,00Fh,080h,001h
    db 03Eh,0EDh
    db 032h,010h,080h,001h
    db 03Eh,07Eh
    db 032h,011h,080h,001h
    db 03Eh,03Eh
    db 032h,012h,080h,001h
    db 03Eh,03Eh
    db 032h,013h,080h,001h
    db 03Eh,032h
    db 032h,014h,080h,001h
    db 03Eh,038h
    db 032h,015h,080h,001h
    db 03Eh,000h
    db 032h,016h,080h,001h
    db 03Eh,000h
    db 032h,017h,080h,001h
    db 03Eh,03Eh
    db 032h,018h,080h,001h
    db 03Eh,067h
    db 032h,019h,080h,001h
    db 03Eh,032h
    db 032h,01Ah,080h,001h
    db 03Eh,039h
    db 032h,01Bh,080h,001h
    db 03Eh,000h
    db 032h,01Ch,080h,001h
    db 03Eh,000h
    db 032h,01Dh,080h,001h
    db 03Eh,03Eh
    db 032h,01Eh,080h,001h
    db 03Eh,0C9h
    db 032h,01Fh,080h,001h
    db 03Eh,032h
    db 032h,020h,080h,001h
    db 03Eh,03Ah
    db 032h,021h,080h,001h
    db 03Eh,000h
    db 032h,022h,080h,001h
    db 03Eh,000h
    db 032h,023h,080h,001h
    db 03Eh,0FFh
    db 032h,024h,080h,001h
    db 03Eh,047h
    db 032h,025h,080h,001h
    db 03Eh,0AFh
    db 032h,026h,080h,001h
    db 03Eh,0EDh
    db 032h,027h,080h,001h
    db 03Eh,06Dh
    db 032h,028h,080h,001h
    db 03Eh,078h
    db 032h,029h,080h,001h
    db 03Eh,040h
    db 032h,02Ah,080h,001h
    db 03Eh,0C3h
    db 032h,02Bh,080h,001h
    db 03Eh
    db LOW ok_RST_38
    db 032h,02Ch,080h,001h
    db 03Eh
    db HIGH ok_RST_38
    db 032h,02Dh,080h,001h
    db 03Eh,0AFh
    db 032h,060h,080h,001h
    db 03Eh,0EDh
    db 032h,061h,080h,001h
    db 03Eh,06Dh
    db 032h,062h,080h,001h
    db 03Eh,03Eh
    db 032h,063h,080h,001h
    db 03Eh,000h
    db 032h,064h,080h,001h
    db 03Eh,040h
    db 032h,065h,080h,001h
    db 03Eh,0C3h
    db 032h,066h,080h,001h
    db 03Eh
    db LOW ok_RST_38
    db 032h,067h,080h,001h
    db 03Eh
    db HIGH ok_RST_38
    db 032h,068h,080h,001h
    db 0C3h,000h,080h,001h
ok_RST_38:
    db 0FEh,067h,0C2h
    dw fail_RST_38
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; RST_38_RET0
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw check30
check30:
    db 0FEh,025h,0C2h
    dw fail_RST_38_RET0
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; RST_38_RET1
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw check31
check31:
    db 0FEh,080h,0C2h
    dw fail_RST_38_RET1
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; RST_38_RET2
    db 03Eh,0A5h
    db 03Ah,001h,000h,003h
    db 040h,0C3h
    dw check32
check32:
    db 0FEh,001h,0C2h
    dw fail_RST_38_RET2
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_00:
    db 0FBh
    db 011h
    dw msg_RST_00
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_00_RET0:
    db 0FBh
    db 011h
    dw msg_RST_00_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_00_RET1:
    db 0FBh
    db 011h
    dw msg_RST_00_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_00_RET2:
    db 0FBh
    db 011h
    dw msg_RST_00_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_08:
    db 0FBh
    db 011h
    dw msg_RST_08
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_08_RET0:
    db 0FBh
    db 011h
    dw msg_RST_08_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_08_RET1:
    db 0FBh
    db 011h
    dw msg_RST_08_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_08_RET2:
    db 0FBh
    db 011h
    dw msg_RST_08_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_10:
    db 0FBh
    db 011h
    dw msg_RST_10
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_10_RET0:
    db 0FBh
    db 011h
    dw msg_RST_10_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_10_RET1:
    db 0FBh
    db 011h
    dw msg_RST_10_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_10_RET2:
    db 0FBh
    db 011h
    dw msg_RST_10_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_18:
    db 0FBh
    db 011h
    dw msg_RST_18
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_18_RET0:
    db 0FBh
    db 011h
    dw msg_RST_18_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_18_RET1:
    db 0FBh
    db 011h
    dw msg_RST_18_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_18_RET2:
    db 0FBh
    db 011h
    dw msg_RST_18_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_20:
    db 0FBh
    db 011h
    dw msg_RST_20
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_20_RET0:
    db 0FBh
    db 011h
    dw msg_RST_20_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_20_RET1:
    db 0FBh
    db 011h
    dw msg_RST_20_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_20_RET2:
    db 0FBh
    db 011h
    dw msg_RST_20_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_28:
    db 0FBh
    db 011h
    dw msg_RST_28
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_28_RET0:
    db 0FBh
    db 011h
    dw msg_RST_28_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_28_RET1:
    db 0FBh
    db 011h
    dw msg_RST_28_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_28_RET2:
    db 0FBh
    db 011h
    dw msg_RST_28_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_30:
    db 0FBh
    db 011h
    dw msg_RST_30
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_30_RET0:
    db 0FBh
    db 011h
    dw msg_RST_30_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_30_RET1:
    db 0FBh
    db 011h
    dw msg_RST_30_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_30_RET2:
    db 0FBh
    db 011h
    dw msg_RST_30_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_38:
    db 0FBh
    db 011h
    dw msg_RST_38
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_38_RET0:
    db 0FBh
    db 011h
    dw msg_RST_38_RET0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_38_RET1:
    db 0FBh
    db 011h
    dw msg_RST_38_RET1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_RST_38_RET2:
    db 0FBh
    db 011h
    dw msg_RST_38_RET2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,032h,031h,052h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,032h,031h,052h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_RST_00:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,030h,00Dh,00Ah,024h
msg_RST_00_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,030h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_00_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,030h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_00_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,030h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_08:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,038h,00Dh,00Ah,024h
msg_RST_08_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,038h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_08_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,038h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_08_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,030h,038h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_10:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,030h,00Dh,00Ah,024h
msg_RST_10_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,030h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_10_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,030h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_10_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,030h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_18:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,038h,00Dh,00Ah,024h
msg_RST_18_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,038h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_18_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,038h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_18_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,031h,038h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_20:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,030h,00Dh,00Ah,024h
msg_RST_20_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,030h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_20_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,030h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_20_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,030h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_28:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,038h,00Dh,00Ah,024h
msg_RST_28_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,038h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_28_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,038h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_28_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,032h,038h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_30:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,030h,00Dh,00Ah,024h
msg_RST_30_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,030h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_30_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,030h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_30_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,030h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
msg_RST_38:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,038h,00Dh,00Ah,024h
msg_RST_38_RET0:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,038h,05Fh,052h,045h,054h,030h,00Dh,00Ah,024h
msg_RST_38_RET1:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,038h,05Fh,052h,045h,054h,031h,00Dh,00Ah,024h
msg_RST_38_RET2:
    db 041h,044h,04Ch,032h,031h,052h,020h,046h,041h,049h,04Ch,020h,052h,053h,054h,05Fh,033h,038h,05Fh,052h,045h,054h,032h,00Dh,00Ah,024h
