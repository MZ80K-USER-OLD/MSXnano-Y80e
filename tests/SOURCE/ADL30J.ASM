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
; BANK2_PREFLIGHT
    db 03Eh,037h
    db 032h
    dw scratch
    db 000h
    db 03Eh,083h
    db 032h
    dw scratch
    db 002h
    db 03Ah
    dw scratch
    db 002h
    db 040h,0C3h
    dw check1
check1:
    db 0FEh,083h,0C2h
    dw fail_BANK2
    db 03Ah
    dw scratch
    db 0FEh,037h,0C2h
    dw fail_ALIAS
    db 0F3h,05Bh,0C3h
    dw step2
    db 000h
step2:
; INSTALL_BANK2_STUB
    db 03Eh,03Eh
    db 032h
    dw stub
    db 002h
    db 03Eh,052h
    db 032h
    dw stub+1
    db 002h
    db 03Eh,001h
    db 032h
    dw stub+2
    db 002h
    db 03Eh,034h
    db 032h
    dw stub+3
    db 002h
    db 03Eh,012h
    db 032h
    dw stub+4
    db 002h
    db 03Eh,03Eh
    db 032h
    dw stub+5
    db 002h
    db 03Eh,000h
    db 032h
    dw stub+6
    db 002h
    db 03Eh,040h
    db 032h
    dw stub+7
    db 002h
    db 03Eh,0C3h
    db 032h
    dw stub+8
    db 002h
    db 040h,0C3h
    dw check2
check2:
    db 0F3h,05Bh,0C3h
    dw step3
    db 000h
step3:
; NZ_00_0
    db 021h
    dw return_NZ_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NZ_00_0
short_NZ_00_0:
    db 0AFh
    db 040h,0C2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_00_0
return_NZ_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_NZ_00_0
    db 0F3h,05Bh,0C3h
    dw step4
    db 000h
step4:
; Z_00_0
    db 021h
    dw return_Z_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_Z_00_0
short_Z_00_0:
    db 03Eh,080h,0B7h,037h
    db 040h,0CAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_00_0
return_Z_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_Z_00_0
    db 0F3h,05Bh,0C3h
    dw step5
    db 000h
step5:
; NC_00_0
    db 021h
    dw return_NC_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NC_00_0
short_NC_00_0:
    db 03Eh,080h,0B7h,037h
    db 040h,0D2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_00_0
return_NC_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_NC_00_0
    db 0F3h,05Bh,0C3h
    dw step6
    db 000h
step6:
; C_00_0
    db 021h
    dw return_C_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_C_00_0
short_C_00_0:
    db 0AFh
    db 040h,0DAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_00_0
return_C_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_C_00_0
    db 0F3h,05Bh,0C3h
    dw step7
    db 000h
step7:
; PO_00_0
    db 021h
    dw return_PO_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PO_00_0
short_PO_00_0:
    db 0AFh
    db 040h,0E2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_00_0
return_PO_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_PO_00_0
    db 0F3h,05Bh,0C3h
    dw step8
    db 000h
step8:
; PE_00_0
    db 021h
    dw return_PE_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PE_00_0
short_PE_00_0:
    db 03Eh,080h,0B7h,037h
    db 040h,0EAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_00_0
return_PE_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_PE_00_0
    db 0F3h,05Bh,0C3h
    dw step9
    db 000h
step9:
; P_00_0
    db 021h
    dw return_P_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_P_00_0
short_P_00_0:
    db 03Eh,080h,0B7h,037h
    db 040h,0F2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_00_0
return_P_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_P_00_0
    db 0F3h,05Bh,0C3h
    dw step10
    db 000h
step10:
; M_00_0
    db 021h
    dw return_M_00_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_M_00_0
short_M_00_0:
    db 0AFh
    db 040h,0FAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_00_0
return_M_00_0:
    db 0FEh,07Fh,0C2h
    dw fail_M_00_0
    db 0F3h,05Bh,0C3h
    dw step11
    db 000h
step11:
; NZ_00_1
    db 021h
    dw return_NZ_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NZ_00_1
short_NZ_00_1:
    db 03Eh,080h,0B7h,037h
    db 040h,0C2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_00_1
return_NZ_00_1:
    db 0FEh,000h,0C2h
    dw fail_NZ_00_1
    db 0F3h,05Bh,0C3h
    dw step12
    db 000h
step12:
; Z_00_1
    db 021h
    dw return_Z_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_Z_00_1
short_Z_00_1:
    db 0AFh
    db 040h,0CAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_00_1
return_Z_00_1:
    db 0FEh,000h,0C2h
    dw fail_Z_00_1
    db 0F3h,05Bh,0C3h
    dw step13
    db 000h
step13:
; NC_00_1
    db 021h
    dw return_NC_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NC_00_1
short_NC_00_1:
    db 0AFh
    db 040h,0D2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_00_1
return_NC_00_1:
    db 0FEh,000h,0C2h
    dw fail_NC_00_1
    db 0F3h,05Bh,0C3h
    dw step14
    db 000h
step14:
; C_00_1
    db 021h
    dw return_C_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_C_00_1
short_C_00_1:
    db 03Eh,080h,0B7h,037h
    db 040h,0DAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_00_1
return_C_00_1:
    db 0FEh,000h,0C2h
    dw fail_C_00_1
    db 0F3h,05Bh,0C3h
    dw step15
    db 000h
step15:
; PO_00_1
    db 021h
    dw return_PO_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PO_00_1
short_PO_00_1:
    db 03Eh,080h,0B7h,037h
    db 040h,0E2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_00_1
return_PO_00_1:
    db 0FEh,000h,0C2h
    dw fail_PO_00_1
    db 0F3h,05Bh,0C3h
    dw step16
    db 000h
step16:
; PE_00_1
    db 021h
    dw return_PE_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PE_00_1
short_PE_00_1:
    db 0AFh
    db 040h,0EAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_00_1
return_PE_00_1:
    db 0FEh,000h,0C2h
    dw fail_PE_00_1
    db 0F3h,05Bh,0C3h
    dw step17
    db 000h
step17:
; P_00_1
    db 021h
    dw return_P_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_P_00_1
short_P_00_1:
    db 0AFh
    db 040h,0F2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_00_1
return_P_00_1:
    db 0FEh,000h,0C2h
    dw fail_P_00_1
    db 0F3h,05Bh,0C3h
    dw step18
    db 000h
step18:
; M_00_1
    db 021h
    dw return_M_00_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_M_00_1
short_M_00_1:
    db 03Eh,080h,0B7h,037h
    db 040h,0FAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_00_1
return_M_00_1:
    db 0FEh,000h,0C2h
    dw fail_M_00_1
    db 0F3h,05Bh,0C3h
    dw step19
    db 000h
step19:
; NZ_01_0
    db 021h
    dw return_NZ_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NZ_01_0
short_NZ_01_0:
    db 0AFh
    db 05Bh,0C2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_01_0
return_NZ_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_NZ_01_0
    db 0F3h,05Bh,0C3h
    dw step20
    db 000h
step20:
; Z_01_0
    db 021h
    dw return_Z_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_Z_01_0
short_Z_01_0:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0CAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_01_0
return_Z_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_Z_01_0
    db 0F3h,05Bh,0C3h
    dw step21
    db 000h
step21:
; NC_01_0
    db 021h
    dw return_NC_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NC_01_0
short_NC_01_0:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0D2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_01_0
return_NC_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_NC_01_0
    db 0F3h,05Bh,0C3h
    dw step22
    db 000h
step22:
; C_01_0
    db 021h
    dw return_C_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_C_01_0
short_C_01_0:
    db 0AFh
    db 05Bh,0DAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_01_0
return_C_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_C_01_0
    db 0F3h,05Bh,0C3h
    dw step23
    db 000h
step23:
; PO_01_0
    db 021h
    dw return_PO_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PO_01_0
short_PO_01_0:
    db 0AFh
    db 05Bh,0E2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_01_0
return_PO_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_PO_01_0
    db 0F3h,05Bh,0C3h
    dw step24
    db 000h
step24:
; PE_01_0
    db 021h
    dw return_PE_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PE_01_0
short_PE_01_0:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0EAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_01_0
return_PE_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_PE_01_0
    db 0F3h,05Bh,0C3h
    dw step25
    db 000h
step25:
; P_01_0
    db 021h
    dw return_P_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_P_01_0
short_P_01_0:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0F2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_01_0
return_P_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_P_01_0
    db 0F3h,05Bh,0C3h
    dw step26
    db 000h
step26:
; M_01_0
    db 021h
    dw return_M_01_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_M_01_0
short_M_01_0:
    db 0AFh
    db 05Bh,0FAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_01_0
return_M_01_0:
    db 0FEh,07Fh,0C2h
    dw fail_M_01_0
    db 0F3h,05Bh,0C3h
    dw step27
    db 000h
step27:
; NZ_01_1
    db 021h
    dw return_NZ_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NZ_01_1
short_NZ_01_1:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0C2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_01_1
return_NZ_01_1:
    db 0FEh,052h,0C2h
    dw fail_NZ_01_1
    db 0F3h,05Bh,0C3h
    dw step28
    db 000h
step28:
; Z_01_1
    db 021h
    dw return_Z_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_Z_01_1
short_Z_01_1:
    db 0AFh
    db 05Bh,0CAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_01_1
return_Z_01_1:
    db 0FEh,052h,0C2h
    dw fail_Z_01_1
    db 0F3h,05Bh,0C3h
    dw step29
    db 000h
step29:
; NC_01_1
    db 021h
    dw return_NC_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_NC_01_1
short_NC_01_1:
    db 0AFh
    db 05Bh,0D2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_01_1
return_NC_01_1:
    db 0FEh,052h,0C2h
    dw fail_NC_01_1
    db 0F3h,05Bh,0C3h
    dw step30
    db 000h
step30:
; C_01_1
    db 021h
    dw return_C_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_C_01_1
short_C_01_1:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0DAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_01_1
return_C_01_1:
    db 0FEh,052h,0C2h
    dw fail_C_01_1
    db 0F3h,05Bh,0C3h
    dw step31
    db 000h
step31:
; PO_01_1
    db 021h
    dw return_PO_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PO_01_1
short_PO_01_1:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0E2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_01_1
return_PO_01_1:
    db 0FEh,052h,0C2h
    dw fail_PO_01_1
    db 0F3h,05Bh,0C3h
    dw step32
    db 000h
step32:
; PE_01_1
    db 021h
    dw return_PE_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_PE_01_1
short_PE_01_1:
    db 0AFh
    db 05Bh,0EAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_01_1
return_PE_01_1:
    db 0FEh,052h,0C2h
    dw fail_PE_01_1
    db 0F3h,05Bh,0C3h
    dw step33
    db 000h
step33:
; P_01_1
    db 021h
    dw return_P_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_P_01_1
short_P_01_1:
    db 0AFh
    db 05Bh,0F2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_01_1
return_P_01_1:
    db 0FEh,052h,0C2h
    dw fail_P_01_1
    db 0F3h,05Bh,0C3h
    dw step34
    db 000h
step34:
; M_01_1
    db 021h
    dw return_M_01_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 040h,0C3h
    dw short_M_01_1
short_M_01_1:
    db 03Eh,080h,0B7h,037h
    db 05Bh,0FAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_01_1
return_M_01_1:
    db 0FEh,052h,0C2h
    dw fail_M_01_1
    db 0F3h,05Bh,0C3h
    dw step35
    db 000h
step35:
; NZ_10_0
    db 021h
    dw return_NZ_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0C2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_10_0
return_NZ_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_NZ_10_0
    db 0F3h,05Bh,0C3h
    dw step36
    db 000h
step36:
; Z_10_0
    db 021h
    dw return_Z_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0CAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_10_0
return_Z_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_Z_10_0
    db 0F3h,05Bh,0C3h
    dw step37
    db 000h
step37:
; NC_10_0
    db 021h
    dw return_NC_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0D2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_10_0
return_NC_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_NC_10_0
    db 0F3h,05Bh,0C3h
    dw step38
    db 000h
step38:
; C_10_0
    db 021h
    dw return_C_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0DAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_10_0
return_C_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_C_10_0
    db 0F3h,05Bh,0C3h
    dw step39
    db 000h
step39:
; PO_10_0
    db 021h
    dw return_PO_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0E2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_10_0
return_PO_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_PO_10_0
    db 0F3h,05Bh,0C3h
    dw step40
    db 000h
step40:
; PE_10_0
    db 021h
    dw return_PE_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0EAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_10_0
return_PE_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_PE_10_0
    db 0F3h,05Bh,0C3h
    dw step41
    db 000h
step41:
; P_10_0
    db 021h
    dw return_P_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0F2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_10_0
return_P_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_P_10_0
    db 0F3h,05Bh,0C3h
    dw step42
    db 000h
step42:
; M_10_0
    db 021h
    dw return_M_10_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0FAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_10_0
return_M_10_0:
    db 0FEh,0A0h,0C2h
    dw fail_M_10_0
    db 0F3h,05Bh,0C3h
    dw step43
    db 000h
step43:
; NZ_10_1
    db 021h
    dw return_NZ_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0C2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_10_1
return_NZ_10_1:
    db 0FEh,000h,0C2h
    dw fail_NZ_10_1
    db 0F3h,05Bh,0C3h
    dw step44
    db 000h
step44:
; Z_10_1
    db 021h
    dw return_Z_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0CAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_10_1
return_Z_10_1:
    db 0FEh,000h,0C2h
    dw fail_Z_10_1
    db 0F3h,05Bh,0C3h
    dw step45
    db 000h
step45:
; NC_10_1
    db 021h
    dw return_NC_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0D2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_10_1
return_NC_10_1:
    db 0FEh,000h,0C2h
    dw fail_NC_10_1
    db 0F3h,05Bh,0C3h
    dw step46
    db 000h
step46:
; C_10_1
    db 021h
    dw return_C_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0DAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_10_1
return_C_10_1:
    db 0FEh,000h,0C2h
    dw fail_C_10_1
    db 0F3h,05Bh,0C3h
    dw step47
    db 000h
step47:
; PO_10_1
    db 021h
    dw return_PO_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0E2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_10_1
return_PO_10_1:
    db 0FEh,000h,0C2h
    dw fail_PO_10_1
    db 0F3h,05Bh,0C3h
    dw step48
    db 000h
step48:
; PE_10_1
    db 021h
    dw return_PE_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0EAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_10_1
return_PE_10_1:
    db 0FEh,000h,0C2h
    dw fail_PE_10_1
    db 0F3h,05Bh,0C3h
    dw step49
    db 000h
step49:
; P_10_1
    db 021h
    dw return_P_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 040h,0F2h
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_10_1
return_P_10_1:
    db 0FEh,000h,0C2h
    dw fail_P_10_1
    db 0F3h,05Bh,0C3h
    dw step50
    db 000h
step50:
; M_10_1
    db 021h
    dw return_M_10_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 040h,0FAh
    dw stub
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_10_1
return_M_10_1:
    db 0FEh,000h,0C2h
    dw fail_M_10_1
    db 0F3h,05Bh,0C3h
    dw step51
    db 000h
step51:
; NZ_11_0
    db 021h
    dw return_NZ_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0C2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_11_0
return_NZ_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_NZ_11_0
    db 0F3h,05Bh,0C3h
    dw step52
    db 000h
step52:
; Z_11_0
    db 021h
    dw return_Z_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0CAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_11_0
return_Z_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_Z_11_0
    db 0F3h,05Bh,0C3h
    dw step53
    db 000h
step53:
; NC_11_0
    db 021h
    dw return_NC_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0D2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_11_0
return_NC_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_NC_11_0
    db 0F3h,05Bh,0C3h
    dw step54
    db 000h
step54:
; C_11_0
    db 021h
    dw return_C_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0DAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_11_0
return_C_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_C_11_0
    db 0F3h,05Bh,0C3h
    dw step55
    db 000h
step55:
; PO_11_0
    db 021h
    dw return_PO_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0E2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_11_0
return_PO_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_PO_11_0
    db 0F3h,05Bh,0C3h
    dw step56
    db 000h
step56:
; PE_11_0
    db 021h
    dw return_PE_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0EAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_11_0
return_PE_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_PE_11_0
    db 0F3h,05Bh,0C3h
    dw step57
    db 000h
step57:
; P_11_0
    db 021h
    dw return_P_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0F2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_11_0
return_P_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_P_11_0
    db 0F3h,05Bh,0C3h
    dw step58
    db 000h
step58:
; M_11_0
    db 021h
    dw return_M_11_0
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0FAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_11_0
return_M_11_0:
    db 0FEh,0A0h,0C2h
    dw fail_M_11_0
    db 0F3h,05Bh,0C3h
    dw step59
    db 000h
step59:
; NZ_11_1
    db 021h
    dw return_NZ_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0C2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NZ_11_1
return_NZ_11_1:
    db 0FEh,052h,0C2h
    dw fail_NZ_11_1
    db 0F3h,05Bh,0C3h
    dw step60
    db 000h
step60:
; Z_11_1
    db 021h
    dw return_Z_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0CAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_Z_11_1
return_Z_11_1:
    db 0FEh,052h,0C2h
    dw fail_Z_11_1
    db 0F3h,05Bh,0C3h
    dw step61
    db 000h
step61:
; NC_11_1
    db 021h
    dw return_NC_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0D2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_NC_11_1
return_NC_11_1:
    db 0FEh,052h,0C2h
    dw fail_NC_11_1
    db 0F3h,05Bh,0C3h
    dw step62
    db 000h
step62:
; C_11_1
    db 021h
    dw return_C_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0DAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_C_11_1
return_C_11_1:
    db 0FEh,052h,0C2h
    dw fail_C_11_1
    db 0F3h,05Bh,0C3h
    dw step63
    db 000h
step63:
; PO_11_1
    db 021h
    dw return_PO_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0E2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PO_11_1
return_PO_11_1:
    db 0FEh,052h,0C2h
    dw fail_PO_11_1
    db 0F3h,05Bh,0C3h
    dw step64
    db 000h
step64:
; PE_11_1
    db 021h
    dw return_PE_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0EAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_PE_11_1
return_PE_11_1:
    db 0FEh,052h,0C2h
    dw fail_PE_11_1
    db 0F3h,05Bh,0C3h
    dw step65
    db 000h
step65:
; P_11_1
    db 021h
    dw return_P_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 0AFh
    db 05Bh,0F2h
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_P_11_1
return_P_11_1:
    db 0FEh,052h,0C2h
    dw fail_P_11_1
    db 0F3h,05Bh,0C3h
    dw step66
    db 000h
step66:
; M_11_1
    db 021h
    dw return_M_11_1
    db 000h
    db 022h
    dw stub+9
    db 000h
    db 022h
    dw stub+9
    db 002h
    db 001h
    dw scratch
    db 000h
    db 03Eh,080h,0B7h,037h
    db 05Bh,0FAh
    dw stub
    db 002h
    db 03Eh,0A0h,001h,034h,012h,03Eh,07Fh,040h,0C3h
    dw return_M_11_1
return_M_11_1:
    db 0FEh,052h,0C2h
    dw fail_M_11_1
    db 0FBh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_BANK2:
    db 0FBh
    db 011h
    dw msg_BANK2
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_ALIAS:
    db 0FBh
    db 011h
    dw msg_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_00_0:
    db 0FBh
    db 011h
    dw msg_NZ_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_00_0:
    db 0FBh
    db 011h
    dw msg_Z_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_00_0:
    db 0FBh
    db 011h
    dw msg_NC_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_00_0:
    db 0FBh
    db 011h
    dw msg_C_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_00_0:
    db 0FBh
    db 011h
    dw msg_PO_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_00_0:
    db 0FBh
    db 011h
    dw msg_PE_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_00_0:
    db 0FBh
    db 011h
    dw msg_P_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_00_0:
    db 0FBh
    db 011h
    dw msg_M_00_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_00_1:
    db 0FBh
    db 011h
    dw msg_NZ_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_00_1:
    db 0FBh
    db 011h
    dw msg_Z_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_00_1:
    db 0FBh
    db 011h
    dw msg_NC_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_00_1:
    db 0FBh
    db 011h
    dw msg_C_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_00_1:
    db 0FBh
    db 011h
    dw msg_PO_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_00_1:
    db 0FBh
    db 011h
    dw msg_PE_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_00_1:
    db 0FBh
    db 011h
    dw msg_P_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_00_1:
    db 0FBh
    db 011h
    dw msg_M_00_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_01_0:
    db 0FBh
    db 011h
    dw msg_NZ_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_01_0:
    db 0FBh
    db 011h
    dw msg_Z_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_01_0:
    db 0FBh
    db 011h
    dw msg_NC_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_01_0:
    db 0FBh
    db 011h
    dw msg_C_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_01_0:
    db 0FBh
    db 011h
    dw msg_PO_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_01_0:
    db 0FBh
    db 011h
    dw msg_PE_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_01_0:
    db 0FBh
    db 011h
    dw msg_P_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_01_0:
    db 0FBh
    db 011h
    dw msg_M_01_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_01_1:
    db 0FBh
    db 011h
    dw msg_NZ_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_01_1:
    db 0FBh
    db 011h
    dw msg_Z_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_01_1:
    db 0FBh
    db 011h
    dw msg_NC_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_01_1:
    db 0FBh
    db 011h
    dw msg_C_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_01_1:
    db 0FBh
    db 011h
    dw msg_PO_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_01_1:
    db 0FBh
    db 011h
    dw msg_PE_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_01_1:
    db 0FBh
    db 011h
    dw msg_P_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_01_1:
    db 0FBh
    db 011h
    dw msg_M_01_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_10_0:
    db 0FBh
    db 011h
    dw msg_NZ_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_10_0:
    db 0FBh
    db 011h
    dw msg_Z_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_10_0:
    db 0FBh
    db 011h
    dw msg_NC_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_10_0:
    db 0FBh
    db 011h
    dw msg_C_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_10_0:
    db 0FBh
    db 011h
    dw msg_PO_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_10_0:
    db 0FBh
    db 011h
    dw msg_PE_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_10_0:
    db 0FBh
    db 011h
    dw msg_P_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_10_0:
    db 0FBh
    db 011h
    dw msg_M_10_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_10_1:
    db 0FBh
    db 011h
    dw msg_NZ_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_10_1:
    db 0FBh
    db 011h
    dw msg_Z_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_10_1:
    db 0FBh
    db 011h
    dw msg_NC_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_10_1:
    db 0FBh
    db 011h
    dw msg_C_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_10_1:
    db 0FBh
    db 011h
    dw msg_PO_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_10_1:
    db 0FBh
    db 011h
    dw msg_PE_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_10_1:
    db 0FBh
    db 011h
    dw msg_P_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_10_1:
    db 0FBh
    db 011h
    dw msg_M_10_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_11_0:
    db 0FBh
    db 011h
    dw msg_NZ_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_11_0:
    db 0FBh
    db 011h
    dw msg_Z_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_11_0:
    db 0FBh
    db 011h
    dw msg_NC_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_11_0:
    db 0FBh
    db 011h
    dw msg_C_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_11_0:
    db 0FBh
    db 011h
    dw msg_PO_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_11_0:
    db 0FBh
    db 011h
    dw msg_PE_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_11_0:
    db 0FBh
    db 011h
    dw msg_P_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_11_0:
    db 0FBh
    db 011h
    dw msg_M_11_0
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NZ_11_1:
    db 0FBh
    db 011h
    dw msg_NZ_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_Z_11_1:
    db 0FBh
    db 011h
    dw msg_Z_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_NC_11_1:
    db 0FBh
    db 011h
    dw msg_NC_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_C_11_1:
    db 0FBh
    db 011h
    dw msg_C_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PO_11_1:
    db 0FBh
    db 011h
    dw msg_PO_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_PE_11_1:
    db 0FBh
    db 011h
    dw msg_PE_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_P_11_1:
    db 0FBh
    db 011h
    dw msg_P_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_M_11_1:
    db 0FBh
    db 011h
    dw msg_M_11_1
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_BANK2:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,042h,041h,04Eh,04Bh,032h,00Dh,00Ah,024h
msg_ALIAS:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_NZ_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_Z_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_NC_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_C_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_PO_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_PE_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_P_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_M_00_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,030h,030h,05Fh,030h,00Dh,00Ah,024h
msg_NZ_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_Z_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_NC_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_C_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_PO_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_PE_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_P_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_M_00_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,030h,030h,05Fh,031h,00Dh,00Ah,024h
msg_NZ_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_Z_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_NC_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_C_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_PO_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_PE_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_P_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_M_01_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,030h,031h,05Fh,030h,00Dh,00Ah,024h
msg_NZ_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_Z_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_NC_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_C_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_PO_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_PE_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_P_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_M_01_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,030h,031h,05Fh,031h,00Dh,00Ah,024h
msg_NZ_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_Z_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_NC_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_C_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_PO_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_PE_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_P_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_M_10_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,031h,030h,05Fh,030h,00Dh,00Ah,024h
msg_NZ_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_Z_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_NC_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_C_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_PO_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_PE_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_P_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_M_10_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,031h,030h,05Fh,031h,00Dh,00Ah,024h
msg_NZ_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_Z_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_NC_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_C_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_PO_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_PE_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_P_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_M_11_0:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,031h,031h,05Fh,030h,00Dh,00Ah,024h
msg_NZ_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,05Ah,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_Z_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,05Ah,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_NC_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Eh,043h,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_C_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,043h,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_PO_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,04Fh,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_PE_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,045h,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_P_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,050h,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
msg_M_11_1:
    db 041h,044h,04Ch,033h,030h,04Ah,020h,046h,041h,049h,04Ch,020h,04Dh,05Fh,031h,031h,05Fh,031h,00Dh,00Ah,024h
stub:
    db 03Eh,051h,001h,034h,012h,03Eh,000h,040h,0C3h,000h,000h,000h
scratch:
    db 000h
