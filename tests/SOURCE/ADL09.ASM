org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
; IX_ZERO: 028100 +0 = 028100
    db 0F3h,05Bh,0C3h
    dw read_IX_ZERO
    db 000h
read_IX_ZERO:
    db 03Eh,030h
    db 032h,000h,081h,002h
    db 03Eh,090h
    db 032h,000h,081h,001h
    db 03Eh,091h
    db 032h,000h,081h,003h
    db 03Eh,092h
    db 032h,000h,081h,004h
    db 0DDh,021h,000h,081h,002h
    db 03Eh,0A5h
    db 0DDh,07Eh,000h
    db 040h,0C3h
    dw readcheck_IX_ZERO
readcheck_IX_ZERO:
    db 0FBh
    db 0FEh,030h,0C2h
    dw fail_IX_ZERO_READ
    db 0F3h,05Bh,0C3h
    dw write_IX_ZERO
    db 000h
write_IX_ZERO:
    db 03Eh,060h
    db 0DDh,077h,000h
    db 03Eh,0A5h
    db 03Ah,000h,081h,002h
    db 040h,0C3h
    dw writecheck_IX_ZERO
writecheck_IX_ZERO:
    db 0FBh
    db 0FEh,060h,0C2h
    dw fail_IX_ZERO_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IX_ZERO_0
    db 000h
alias_IX_ZERO_0:
    db 03Ah,000h,081h,001h
    db 040h,0C3h
    dw aliascheck_IX_ZERO_0
aliascheck_IX_ZERO_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IX_ZERO_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_ZERO_1
    db 000h
alias_IX_ZERO_1:
    db 03Ah,000h,081h,003h
    db 040h,0C3h
    dw aliascheck_IX_ZERO_1
aliascheck_IX_ZERO_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IX_ZERO_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_ZERO_2
    db 000h
alias_IX_ZERO_2:
    db 03Ah,000h,081h,004h
    db 040h,0C3h
    dw aliascheck_IX_ZERO_2
aliascheck_IX_ZERO_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IX_ZERO_ALIAS
; IX_PLUS: 028100 +127 = 02817F
    db 0F3h,05Bh,0C3h
    dw read_IX_PLUS
    db 000h
read_IX_PLUS:
    db 03Eh,031h
    db 032h,07Fh,081h,002h
    db 03Eh,090h
    db 032h,07Fh,081h,001h
    db 03Eh,091h
    db 032h,07Fh,081h,003h
    db 03Eh,092h
    db 032h,07Fh,081h,004h
    db 0DDh,021h,000h,081h,002h
    db 03Eh,0A5h
    db 0DDh,07Eh,07Fh
    db 040h,0C3h
    dw readcheck_IX_PLUS
readcheck_IX_PLUS:
    db 0FBh
    db 0FEh,031h,0C2h
    dw fail_IX_PLUS_READ
    db 0F3h,05Bh,0C3h
    dw write_IX_PLUS
    db 000h
write_IX_PLUS:
    db 03Eh,061h
    db 0DDh,077h,07Fh
    db 03Eh,0A5h
    db 03Ah,07Fh,081h,002h
    db 040h,0C3h
    dw writecheck_IX_PLUS
writecheck_IX_PLUS:
    db 0FBh
    db 0FEh,061h,0C2h
    dw fail_IX_PLUS_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IX_PLUS_0
    db 000h
alias_IX_PLUS_0:
    db 03Ah,07Fh,081h,001h
    db 040h,0C3h
    dw aliascheck_IX_PLUS_0
aliascheck_IX_PLUS_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IX_PLUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_PLUS_1
    db 000h
alias_IX_PLUS_1:
    db 03Ah,07Fh,081h,003h
    db 040h,0C3h
    dw aliascheck_IX_PLUS_1
aliascheck_IX_PLUS_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IX_PLUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_PLUS_2
    db 000h
alias_IX_PLUS_2:
    db 03Ah,07Fh,081h,004h
    db 040h,0C3h
    dw aliascheck_IX_PLUS_2
aliascheck_IX_PLUS_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IX_PLUS_ALIAS
; IX_MINUS: 028180 -128 = 028100
    db 0F3h,05Bh,0C3h
    dw read_IX_MINUS
    db 000h
read_IX_MINUS:
    db 03Eh,032h
    db 032h,000h,081h,002h
    db 03Eh,090h
    db 032h,000h,081h,001h
    db 03Eh,091h
    db 032h,000h,081h,003h
    db 03Eh,092h
    db 032h,000h,081h,004h
    db 0DDh,021h,080h,081h,002h
    db 03Eh,0A5h
    db 0DDh,07Eh,080h
    db 040h,0C3h
    dw readcheck_IX_MINUS
readcheck_IX_MINUS:
    db 0FBh
    db 0FEh,032h,0C2h
    dw fail_IX_MINUS_READ
    db 0F3h,05Bh,0C3h
    dw write_IX_MINUS
    db 000h
write_IX_MINUS:
    db 03Eh,062h
    db 0DDh,077h,080h
    db 03Eh,0A5h
    db 03Ah,000h,081h,002h
    db 040h,0C3h
    dw writecheck_IX_MINUS
writecheck_IX_MINUS:
    db 0FBh
    db 0FEh,062h,0C2h
    dw fail_IX_MINUS_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IX_MINUS_0
    db 000h
alias_IX_MINUS_0:
    db 03Ah,000h,081h,001h
    db 040h,0C3h
    dw aliascheck_IX_MINUS_0
aliascheck_IX_MINUS_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IX_MINUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_MINUS_1
    db 000h
alias_IX_MINUS_1:
    db 03Ah,000h,081h,003h
    db 040h,0C3h
    dw aliascheck_IX_MINUS_1
aliascheck_IX_MINUS_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IX_MINUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_MINUS_2
    db 000h
alias_IX_MINUS_2:
    db 03Ah,000h,081h,004h
    db 040h,0C3h
    dw aliascheck_IX_MINUS_2
aliascheck_IX_MINUS_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IX_MINUS_ALIAS
; IX_CARRY: 01FFFF +1 = 020000
    db 0F3h,05Bh,0C3h
    dw read_IX_CARRY
    db 000h
read_IX_CARRY:
    db 03Eh,033h
    db 032h,000h,000h,002h
    db 03Eh,090h
    db 032h,000h,000h,001h
    db 03Eh,091h
    db 032h,000h,000h,003h
    db 03Eh,092h
    db 032h,000h,000h,004h
    db 0DDh,021h,0FFh,0FFh,001h
    db 03Eh,0A5h
    db 0DDh,07Eh,001h
    db 040h,0C3h
    dw readcheck_IX_CARRY
readcheck_IX_CARRY:
    db 0FBh
    db 0FEh,033h,0C2h
    dw fail_IX_CARRY_READ
    db 0F3h,05Bh,0C3h
    dw write_IX_CARRY
    db 000h
write_IX_CARRY:
    db 03Eh,063h
    db 0DDh,077h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw writecheck_IX_CARRY
writecheck_IX_CARRY:
    db 0FBh
    db 0FEh,063h,0C2h
    dw fail_IX_CARRY_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IX_CARRY_0
    db 000h
alias_IX_CARRY_0:
    db 03Ah,000h,000h,001h
    db 040h,0C3h
    dw aliascheck_IX_CARRY_0
aliascheck_IX_CARRY_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IX_CARRY_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_CARRY_1
    db 000h
alias_IX_CARRY_1:
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw aliascheck_IX_CARRY_1
aliascheck_IX_CARRY_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IX_CARRY_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_CARRY_2
    db 000h
alias_IX_CARRY_2:
    db 03Ah,000h,000h,004h
    db 040h,0C3h
    dw aliascheck_IX_CARRY_2
aliascheck_IX_CARRY_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IX_CARRY_ALIAS
; IX_BORROW: 020000 -1 = 01FFFF
    db 0F3h,05Bh,0C3h
    dw read_IX_BORROW
    db 000h
read_IX_BORROW:
    db 03Eh,034h
    db 032h,0FFh,0FFh,001h
    db 03Eh,090h
    db 032h,0FFh,0FFh,002h
    db 03Eh,091h
    db 032h,0FFh,0FFh,003h
    db 03Eh,092h
    db 032h,0FFh,0FFh,004h
    db 0DDh,021h,000h,000h,002h
    db 03Eh,0A5h
    db 0DDh,07Eh,0FFh
    db 040h,0C3h
    dw readcheck_IX_BORROW
readcheck_IX_BORROW:
    db 0FBh
    db 0FEh,034h,0C2h
    dw fail_IX_BORROW_READ
    db 0F3h,05Bh,0C3h
    dw write_IX_BORROW
    db 000h
write_IX_BORROW:
    db 03Eh,064h
    db 0DDh,077h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw writecheck_IX_BORROW
writecheck_IX_BORROW:
    db 0FBh
    db 0FEh,064h,0C2h
    dw fail_IX_BORROW_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IX_BORROW_0
    db 000h
alias_IX_BORROW_0:
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw aliascheck_IX_BORROW_0
aliascheck_IX_BORROW_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IX_BORROW_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_BORROW_1
    db 000h
alias_IX_BORROW_1:
    db 03Ah,0FFh,0FFh,003h
    db 040h,0C3h
    dw aliascheck_IX_BORROW_1
aliascheck_IX_BORROW_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IX_BORROW_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IX_BORROW_2
    db 000h
alias_IX_BORROW_2:
    db 03Ah,0FFh,0FFh,004h
    db 040h,0C3h
    dw aliascheck_IX_BORROW_2
aliascheck_IX_BORROW_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IX_BORROW_ALIAS
; IY_ZERO: 038100 +0 = 038100
    db 0F3h,05Bh,0C3h
    dw read_IY_ZERO
    db 000h
read_IY_ZERO:
    db 03Eh,035h
    db 032h,000h,081h,003h
    db 03Eh,090h
    db 032h,000h,081h,001h
    db 03Eh,091h
    db 032h,000h,081h,002h
    db 03Eh,092h
    db 032h,000h,081h,004h
    db 0FDh,021h,000h,081h,003h
    db 03Eh,0A5h
    db 0FDh,07Eh,000h
    db 040h,0C3h
    dw readcheck_IY_ZERO
readcheck_IY_ZERO:
    db 0FBh
    db 0FEh,035h,0C2h
    dw fail_IY_ZERO_READ
    db 0F3h,05Bh,0C3h
    dw write_IY_ZERO
    db 000h
write_IY_ZERO:
    db 03Eh,065h
    db 0FDh,077h,000h
    db 03Eh,0A5h
    db 03Ah,000h,081h,003h
    db 040h,0C3h
    dw writecheck_IY_ZERO
writecheck_IY_ZERO:
    db 0FBh
    db 0FEh,065h,0C2h
    dw fail_IY_ZERO_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IY_ZERO_0
    db 000h
alias_IY_ZERO_0:
    db 03Ah,000h,081h,001h
    db 040h,0C3h
    dw aliascheck_IY_ZERO_0
aliascheck_IY_ZERO_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IY_ZERO_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_ZERO_1
    db 000h
alias_IY_ZERO_1:
    db 03Ah,000h,081h,002h
    db 040h,0C3h
    dw aliascheck_IY_ZERO_1
aliascheck_IY_ZERO_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IY_ZERO_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_ZERO_2
    db 000h
alias_IY_ZERO_2:
    db 03Ah,000h,081h,004h
    db 040h,0C3h
    dw aliascheck_IY_ZERO_2
aliascheck_IY_ZERO_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IY_ZERO_ALIAS
; IY_PLUS: 038100 +127 = 03817F
    db 0F3h,05Bh,0C3h
    dw read_IY_PLUS
    db 000h
read_IY_PLUS:
    db 03Eh,036h
    db 032h,07Fh,081h,003h
    db 03Eh,090h
    db 032h,07Fh,081h,001h
    db 03Eh,091h
    db 032h,07Fh,081h,002h
    db 03Eh,092h
    db 032h,07Fh,081h,004h
    db 0FDh,021h,000h,081h,003h
    db 03Eh,0A5h
    db 0FDh,07Eh,07Fh
    db 040h,0C3h
    dw readcheck_IY_PLUS
readcheck_IY_PLUS:
    db 0FBh
    db 0FEh,036h,0C2h
    dw fail_IY_PLUS_READ
    db 0F3h,05Bh,0C3h
    dw write_IY_PLUS
    db 000h
write_IY_PLUS:
    db 03Eh,066h
    db 0FDh,077h,07Fh
    db 03Eh,0A5h
    db 03Ah,07Fh,081h,003h
    db 040h,0C3h
    dw writecheck_IY_PLUS
writecheck_IY_PLUS:
    db 0FBh
    db 0FEh,066h,0C2h
    dw fail_IY_PLUS_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IY_PLUS_0
    db 000h
alias_IY_PLUS_0:
    db 03Ah,07Fh,081h,001h
    db 040h,0C3h
    dw aliascheck_IY_PLUS_0
aliascheck_IY_PLUS_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IY_PLUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_PLUS_1
    db 000h
alias_IY_PLUS_1:
    db 03Ah,07Fh,081h,002h
    db 040h,0C3h
    dw aliascheck_IY_PLUS_1
aliascheck_IY_PLUS_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IY_PLUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_PLUS_2
    db 000h
alias_IY_PLUS_2:
    db 03Ah,07Fh,081h,004h
    db 040h,0C3h
    dw aliascheck_IY_PLUS_2
aliascheck_IY_PLUS_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IY_PLUS_ALIAS
; IY_MINUS: 038180 -128 = 038100
    db 0F3h,05Bh,0C3h
    dw read_IY_MINUS
    db 000h
read_IY_MINUS:
    db 03Eh,037h
    db 032h,000h,081h,003h
    db 03Eh,090h
    db 032h,000h,081h,001h
    db 03Eh,091h
    db 032h,000h,081h,002h
    db 03Eh,092h
    db 032h,000h,081h,004h
    db 0FDh,021h,080h,081h,003h
    db 03Eh,0A5h
    db 0FDh,07Eh,080h
    db 040h,0C3h
    dw readcheck_IY_MINUS
readcheck_IY_MINUS:
    db 0FBh
    db 0FEh,037h,0C2h
    dw fail_IY_MINUS_READ
    db 0F3h,05Bh,0C3h
    dw write_IY_MINUS
    db 000h
write_IY_MINUS:
    db 03Eh,067h
    db 0FDh,077h,080h
    db 03Eh,0A5h
    db 03Ah,000h,081h,003h
    db 040h,0C3h
    dw writecheck_IY_MINUS
writecheck_IY_MINUS:
    db 0FBh
    db 0FEh,067h,0C2h
    dw fail_IY_MINUS_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IY_MINUS_0
    db 000h
alias_IY_MINUS_0:
    db 03Ah,000h,081h,001h
    db 040h,0C3h
    dw aliascheck_IY_MINUS_0
aliascheck_IY_MINUS_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IY_MINUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_MINUS_1
    db 000h
alias_IY_MINUS_1:
    db 03Ah,000h,081h,002h
    db 040h,0C3h
    dw aliascheck_IY_MINUS_1
aliascheck_IY_MINUS_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IY_MINUS_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_MINUS_2
    db 000h
alias_IY_MINUS_2:
    db 03Ah,000h,081h,004h
    db 040h,0C3h
    dw aliascheck_IY_MINUS_2
aliascheck_IY_MINUS_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IY_MINUS_ALIAS
; IY_CARRY: 02FFFF +1 = 030000
    db 0F3h,05Bh,0C3h
    dw read_IY_CARRY
    db 000h
read_IY_CARRY:
    db 03Eh,038h
    db 032h,000h,000h,003h
    db 03Eh,090h
    db 032h,000h,000h,001h
    db 03Eh,091h
    db 032h,000h,000h,002h
    db 03Eh,092h
    db 032h,000h,000h,004h
    db 0FDh,021h,0FFh,0FFh,002h
    db 03Eh,0A5h
    db 0FDh,07Eh,001h
    db 040h,0C3h
    dw readcheck_IY_CARRY
readcheck_IY_CARRY:
    db 0FBh
    db 0FEh,038h,0C2h
    dw fail_IY_CARRY_READ
    db 0F3h,05Bh,0C3h
    dw write_IY_CARRY
    db 000h
write_IY_CARRY:
    db 03Eh,068h
    db 0FDh,077h,001h
    db 03Eh,0A5h
    db 03Ah,000h,000h,003h
    db 040h,0C3h
    dw writecheck_IY_CARRY
writecheck_IY_CARRY:
    db 0FBh
    db 0FEh,068h,0C2h
    dw fail_IY_CARRY_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IY_CARRY_0
    db 000h
alias_IY_CARRY_0:
    db 03Ah,000h,000h,001h
    db 040h,0C3h
    dw aliascheck_IY_CARRY_0
aliascheck_IY_CARRY_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IY_CARRY_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_CARRY_1
    db 000h
alias_IY_CARRY_1:
    db 03Ah,000h,000h,002h
    db 040h,0C3h
    dw aliascheck_IY_CARRY_1
aliascheck_IY_CARRY_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IY_CARRY_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_CARRY_2
    db 000h
alias_IY_CARRY_2:
    db 03Ah,000h,000h,004h
    db 040h,0C3h
    dw aliascheck_IY_CARRY_2
aliascheck_IY_CARRY_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IY_CARRY_ALIAS
; IY_BORROW: 030000 -1 = 02FFFF
    db 0F3h,05Bh,0C3h
    dw read_IY_BORROW
    db 000h
read_IY_BORROW:
    db 03Eh,039h
    db 032h,0FFh,0FFh,002h
    db 03Eh,090h
    db 032h,0FFh,0FFh,001h
    db 03Eh,091h
    db 032h,0FFh,0FFh,003h
    db 03Eh,092h
    db 032h,0FFh,0FFh,004h
    db 0FDh,021h,000h,000h,003h
    db 03Eh,0A5h
    db 0FDh,07Eh,0FFh
    db 040h,0C3h
    dw readcheck_IY_BORROW
readcheck_IY_BORROW:
    db 0FBh
    db 0FEh,039h,0C2h
    dw fail_IY_BORROW_READ
    db 0F3h,05Bh,0C3h
    dw write_IY_BORROW
    db 000h
write_IY_BORROW:
    db 03Eh,069h
    db 0FDh,077h,0FFh
    db 03Eh,0A5h
    db 03Ah,0FFh,0FFh,002h
    db 040h,0C3h
    dw writecheck_IY_BORROW
writecheck_IY_BORROW:
    db 0FBh
    db 0FEh,069h,0C2h
    dw fail_IY_BORROW_WRITE
    db 0F3h,05Bh,0C3h
    dw alias_IY_BORROW_0
    db 000h
alias_IY_BORROW_0:
    db 03Ah,0FFh,0FFh,001h
    db 040h,0C3h
    dw aliascheck_IY_BORROW_0
aliascheck_IY_BORROW_0:
    db 0FBh
    db 0FEh,090h,0C2h
    dw fail_IY_BORROW_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_BORROW_1
    db 000h
alias_IY_BORROW_1:
    db 03Ah,0FFh,0FFh,003h
    db 040h,0C3h
    dw aliascheck_IY_BORROW_1
aliascheck_IY_BORROW_1:
    db 0FBh
    db 0FEh,091h,0C2h
    dw fail_IY_BORROW_ALIAS
    db 0F3h,05Bh,0C3h
    dw alias_IY_BORROW_2
    db 000h
alias_IY_BORROW_2:
    db 03Ah,0FFh,0FFh,004h
    db 040h,0C3h
    dw aliascheck_IY_BORROW_2
aliascheck_IY_BORROW_2:
    db 0FBh
    db 0FEh,092h,0C2h
    dw fail_IY_BORROW_ALIAS
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ZERO_READ:
    db 011h
    dw msg_IX_ZERO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ZERO_WRITE:
    db 011h
    dw msg_IX_ZERO_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_ZERO_ALIAS:
    db 011h
    dw msg_IX_ZERO_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PLUS_READ:
    db 011h
    dw msg_IX_PLUS_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PLUS_WRITE:
    db 011h
    dw msg_IX_PLUS_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_PLUS_ALIAS:
    db 011h
    dw msg_IX_PLUS_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_MINUS_READ:
    db 011h
    dw msg_IX_MINUS_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_MINUS_WRITE:
    db 011h
    dw msg_IX_MINUS_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_MINUS_ALIAS:
    db 011h
    dw msg_IX_MINUS_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_CARRY_READ:
    db 011h
    dw msg_IX_CARRY_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_CARRY_WRITE:
    db 011h
    dw msg_IX_CARRY_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_CARRY_ALIAS:
    db 011h
    dw msg_IX_CARRY_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BORROW_READ:
    db 011h
    dw msg_IX_BORROW_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BORROW_WRITE:
    db 011h
    dw msg_IX_BORROW_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IX_BORROW_ALIAS:
    db 011h
    dw msg_IX_BORROW_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ZERO_READ:
    db 011h
    dw msg_IY_ZERO_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ZERO_WRITE:
    db 011h
    dw msg_IY_ZERO_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_ZERO_ALIAS:
    db 011h
    dw msg_IY_ZERO_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PLUS_READ:
    db 011h
    dw msg_IY_PLUS_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PLUS_WRITE:
    db 011h
    dw msg_IY_PLUS_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_PLUS_ALIAS:
    db 011h
    dw msg_IY_PLUS_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_MINUS_READ:
    db 011h
    dw msg_IY_MINUS_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_MINUS_WRITE:
    db 011h
    dw msg_IY_MINUS_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_MINUS_ALIAS:
    db 011h
    dw msg_IY_MINUS_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_CARRY_READ:
    db 011h
    dw msg_IY_CARRY_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_CARRY_WRITE:
    db 011h
    dw msg_IY_CARRY_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_CARRY_ALIAS:
    db 011h
    dw msg_IY_CARRY_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BORROW_READ:
    db 011h
    dw msg_IY_BORROW_READ
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BORROW_WRITE:
    db 011h
    dw msg_IY_BORROW_WRITE
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
fail_IY_BORROW_ALIAS:
    db 011h
    dw msg_IY_BORROW_ALIAS
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 041h,044h,04Ch,030h,039h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 041h,044h,04Ch,030h,039h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
msg_IX_ZERO_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,045h,052h,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_ZERO_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,045h,052h,04Fh,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_ZERO_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,05Ah,045h,052h,04Fh,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_PLUS_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,04Ch,055h,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_PLUS_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,04Ch,055h,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_PLUS_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,050h,04Ch,055h,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_MINUS_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_MINUS_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_MINUS_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_CARRY_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,041h,052h,052h,059h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_CARRY_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,041h,052h,052h,059h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_CARRY_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,043h,041h,052h,052h,059h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IX_BORROW_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IX_BORROW_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IX_BORROW_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,058h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_ZERO_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,045h,052h,04Fh,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_ZERO_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,045h,052h,04Fh,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_ZERO_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,05Ah,045h,052h,04Fh,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_PLUS_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,04Ch,055h,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_PLUS_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,04Ch,055h,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_PLUS_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,050h,04Ch,055h,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_MINUS_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_MINUS_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_MINUS_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,04Dh,049h,04Eh,055h,053h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_CARRY_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,041h,052h,052h,059h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_CARRY_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,041h,052h,052h,059h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_CARRY_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,043h,041h,052h,052h,059h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
msg_IY_BORROW_READ:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,052h,045h,041h,044h,00Dh,00Ah,024h
msg_IY_BORROW_WRITE:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,057h,052h,049h,054h,045h,00Dh,00Ah,024h
msg_IY_BORROW_ALIAS:
    db 041h,044h,04Ch,030h,039h,020h,046h,041h,049h,04Ch,020h,049h,059h,05Fh,042h,04Fh,052h,052h,04Fh,057h,05Fh,041h,04Ch,049h,041h,053h,00Dh,00Ah,024h
