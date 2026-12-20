org 0100h
    db 011h
    dw startmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0DDh,0E5h,0FDh,0E5h
    db 0F3h,05Bh,0C3h
    dw setup1
    db 000h
setup1:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave1
leave1:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup2
    db 000h
setup2:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave2
leave2:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup3
    db 000h
setup3:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave3
leave3:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup4
    db 000h
setup4:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave4
leave4:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup5
    db 000h
setup5:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave5
leave5:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup6
    db 000h
setup6:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave6
leave6:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup7
    db 000h
setup7:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave7
leave7:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup8
    db 000h
setup8:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave8
leave8:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup9
    db 000h
setup9:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave9
leave9:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup10
    db 000h
setup10:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave10
leave10:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup11
    db 000h
setup11:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave11
leave11:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup12
    db 000h
setup12:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave12
leave12:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup13
    db 000h
setup13:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave13
leave13:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup14
    db 000h
setup14:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave14
leave14:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup15
    db 000h
setup15:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave15
leave15:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup16
    db 000h
setup16:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave16
leave16:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup17
    db 000h
setup17:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave17
leave17:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup18
    db 000h
setup18:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave18
leave18:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup19
    db 000h
setup19:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave19
leave19:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup20
    db 000h
setup20:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave20
leave20:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup21
    db 000h
setup21:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave21
leave21:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup22
    db 000h
setup22:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave22
leave22:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup23
    db 000h
setup23:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave23
leave23:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup24
    db 000h
setup24:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave24
leave24:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup25
    db 000h
setup25:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave25
leave25:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup26
    db 000h
setup26:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave26
leave26:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup27
    db 000h
setup27:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave27
leave27:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup28
    db 000h
setup28:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave28
leave28:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup29
    db 000h
setup29:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave29
leave29:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup30
    db 000h
setup30:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave30
leave30:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup31
    db 000h
setup31:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short31
short31:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup32
    db 000h
setup32:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short32
short32:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup33
    db 000h
setup33:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short33
short33:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup34
    db 000h
setup34:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short34
short34:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup35
    db 000h
setup35:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short35
short35:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup36
    db 000h
setup36:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short36
short36:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup37
    db 000h
setup37:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short37
short37:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup38
    db 000h
setup38:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short38
short38:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup39
    db 000h
setup39:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short39
short39:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup40
    db 000h
setup40:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short40
short40:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup41
    db 000h
setup41:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short41
short41:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup42
    db 000h
setup42:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short42
short42:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup43
    db 000h
setup43:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short43
short43:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup44
    db 000h
setup44:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short44
short44:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup45
    db 000h
setup45:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short45
short45:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup46
    db 000h
setup46:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short46
short46:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup47
    db 000h
setup47:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short47
short47:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup48
    db 000h
setup48:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short48
short48:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup49
    db 000h
setup49:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short49
short49:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup50
    db 000h
setup50:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short50
short50:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup51
    db 000h
setup51:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short51
short51:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup52
    db 000h
setup52:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short52
short52:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup53
    db 000h
setup53:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short53
short53:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup54
    db 000h
setup54:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short54
short54:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup55
    db 000h
setup55:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short55
short55:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup56
    db 000h
setup56:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short56
short56:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup57
    db 000h
setup57:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short57
short57:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup58
    db 000h
setup58:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short58
short58:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup59
    db 000h
setup59:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short59
short59:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup60
    db 000h
setup60:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short60
short60:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup61
    db 000h
setup61:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave61
leave61:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup62
    db 000h
setup62:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave62
leave62:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup63
    db 000h
setup63:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave63
leave63:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup64
    db 000h
setup64:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave64
leave64:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup65
    db 000h
setup65:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 003h
    db 040h,0C3h
    dw leave65
leave65:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup66
    db 000h
setup66:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 00Bh
    db 040h,0C3h
    dw leave66
leave66:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup67
    db 000h
setup67:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave67
leave67:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup68
    db 000h
setup68:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave68
leave68:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup69
    db 000h
setup69:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave69
leave69:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup70
    db 000h
setup70:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave70
leave70:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup71
    db 000h
setup71:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 003h
    db 040h,0C3h
    dw leave71
leave71:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup72
    db 000h
setup72:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 00Bh
    db 040h,0C3h
    dw leave72
leave72:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup73
    db 000h
setup73:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave73
leave73:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup74
    db 000h
setup74:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave74
leave74:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup75
    db 000h
setup75:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave75
leave75:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup76
    db 000h
setup76:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave76
leave76:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup77
    db 000h
setup77:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 003h
    db 040h,0C3h
    dw leave77
leave77:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup78
    db 000h
setup78:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 00Bh
    db 040h,0C3h
    dw leave78
leave78:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup79
    db 000h
setup79:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave79
leave79:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup80
    db 000h
setup80:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave80
leave80:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup81
    db 000h
setup81:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave81
leave81:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup82
    db 000h
setup82:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave82
leave82:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup83
    db 000h
setup83:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 003h
    db 040h,0C3h
    dw leave83
leave83:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup84
    db 000h
setup84:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 00Bh
    db 040h,0C3h
    dw leave84
leave84:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup85
    db 000h
setup85:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave85
leave85:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup86
    db 000h
setup86:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave86
leave86:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup87
    db 000h
setup87:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave87
leave87:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup88
    db 000h
setup88:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave88
leave88:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup89
    db 000h
setup89:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 003h
    db 040h,0C3h
    dw leave89
leave89:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup90
    db 000h
setup90:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 00Bh
    db 040h,0C3h
    dw leave90
leave90:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup91
    db 000h
setup91:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short91
short91:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup92
    db 000h
setup92:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short92
short92:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup93
    db 000h
setup93:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short93
short93:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup94
    db 000h
setup94:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short94
short94:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup95
    db 000h
setup95:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short95
short95:
    db 0FBh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup96
    db 000h
setup96:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short96
short96:
    db 0FBh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup97
    db 000h
setup97:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short97
short97:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup98
    db 000h
setup98:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short98
short98:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup99
    db 000h
setup99:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short99
short99:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup100
    db 000h
setup100:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short100
short100:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup101
    db 000h
setup101:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short101
short101:
    db 0FBh
    db 040h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup102
    db 000h
setup102:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short102
short102:
    db 0FBh
    db 040h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup103
    db 000h
setup103:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short103
short103:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup104
    db 000h
setup104:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short104
short104:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup105
    db 000h
setup105:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short105
short105:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup106
    db 000h
setup106:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short106
short106:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup107
    db 000h
setup107:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short107
short107:
    db 0FBh
    db 049h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup108
    db 000h
setup108:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short108
short108:
    db 0FBh
    db 049h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup109
    db 000h
setup109:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short109
short109:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup110
    db 000h
setup110:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short110
short110:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup111
    db 000h
setup111:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short111
short111:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup112
    db 000h
setup112:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short112
short112:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup113
    db 000h
setup113:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short113
short113:
    db 0FBh
    db 052h
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup114
    db 000h
setup114:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short114
short114:
    db 0FBh
    db 052h
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup115
    db 000h
setup115:
    db 001h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short115
short115:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup116
    db 000h
setup116:
    db 001h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short116
short116:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup117
    db 000h
setup117:
    db 001h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short117
short117:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup118
    db 000h
setup118:
    db 001h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short118
short118:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0F3h,05Bh,0C3h
    dw setup119
    db 000h
setup119:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short119
short119:
    db 0FBh
    db 05Bh
    db 003h
    db 0F3h,05Bh,0C3h
    dw setup120
    db 000h
setup120:
    db 001h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short120
short120:
    db 0FBh
    db 05Bh
    db 00Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup121
    db 000h
setup121:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave121
leave121:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup122
    db 000h
setup122:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave122
leave122:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup123
    db 000h
setup123:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave123
leave123:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup124
    db 000h
setup124:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave124
leave124:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup125
    db 000h
setup125:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave125
leave125:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup126
    db 000h
setup126:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave126
leave126:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup127
    db 000h
setup127:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave127
leave127:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup128
    db 000h
setup128:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave128
leave128:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup129
    db 000h
setup129:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave129
leave129:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup130
    db 000h
setup130:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave130
leave130:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup131
    db 000h
setup131:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave131
leave131:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup132
    db 000h
setup132:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave132
leave132:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup133
    db 000h
setup133:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave133
leave133:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup134
    db 000h
setup134:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave134
leave134:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup135
    db 000h
setup135:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave135
leave135:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup136
    db 000h
setup136:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave136
leave136:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup137
    db 000h
setup137:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave137
leave137:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup138
    db 000h
setup138:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave138
leave138:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup139
    db 000h
setup139:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave139
leave139:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup140
    db 000h
setup140:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave140
leave140:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup141
    db 000h
setup141:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave141
leave141:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup142
    db 000h
setup142:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave142
leave142:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup143
    db 000h
setup143:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave143
leave143:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup144
    db 000h
setup144:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave144
leave144:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup145
    db 000h
setup145:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave145
leave145:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup146
    db 000h
setup146:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave146
leave146:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup147
    db 000h
setup147:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave147
leave147:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup148
    db 000h
setup148:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave148
leave148:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup149
    db 000h
setup149:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave149
leave149:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup150
    db 000h
setup150:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave150
leave150:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup151
    db 000h
setup151:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short151
short151:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup152
    db 000h
setup152:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short152
short152:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup153
    db 000h
setup153:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short153
short153:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup154
    db 000h
setup154:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short154
short154:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup155
    db 000h
setup155:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short155
short155:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup156
    db 000h
setup156:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short156
short156:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup157
    db 000h
setup157:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short157
short157:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup158
    db 000h
setup158:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short158
short158:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup159
    db 000h
setup159:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short159
short159:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup160
    db 000h
setup160:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short160
short160:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup161
    db 000h
setup161:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short161
short161:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup162
    db 000h
setup162:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short162
short162:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup163
    db 000h
setup163:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short163
short163:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup164
    db 000h
setup164:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short164
short164:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup165
    db 000h
setup165:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short165
short165:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup166
    db 000h
setup166:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short166
short166:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup167
    db 000h
setup167:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short167
short167:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup168
    db 000h
setup168:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short168
short168:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup169
    db 000h
setup169:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short169
short169:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup170
    db 000h
setup170:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short170
short170:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup171
    db 000h
setup171:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short171
short171:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup172
    db 000h
setup172:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short172
short172:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup173
    db 000h
setup173:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short173
short173:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup174
    db 000h
setup174:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short174
short174:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup175
    db 000h
setup175:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short175
short175:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup176
    db 000h
setup176:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short176
short176:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup177
    db 000h
setup177:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short177
short177:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup178
    db 000h
setup178:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short178
short178:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup179
    db 000h
setup179:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short179
short179:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup180
    db 000h
setup180:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short180
short180:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup181
    db 000h
setup181:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave181
leave181:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup182
    db 000h
setup182:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave182
leave182:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup183
    db 000h
setup183:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave183
leave183:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup184
    db 000h
setup184:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave184
leave184:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup185
    db 000h
setup185:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 013h
    db 040h,0C3h
    dw leave185
leave185:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup186
    db 000h
setup186:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 01Bh
    db 040h,0C3h
    dw leave186
leave186:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup187
    db 000h
setup187:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave187
leave187:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup188
    db 000h
setup188:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave188
leave188:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup189
    db 000h
setup189:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave189
leave189:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup190
    db 000h
setup190:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave190
leave190:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup191
    db 000h
setup191:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 013h
    db 040h,0C3h
    dw leave191
leave191:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup192
    db 000h
setup192:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 01Bh
    db 040h,0C3h
    dw leave192
leave192:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup193
    db 000h
setup193:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave193
leave193:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup194
    db 000h
setup194:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave194
leave194:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup195
    db 000h
setup195:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave195
leave195:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup196
    db 000h
setup196:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave196
leave196:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup197
    db 000h
setup197:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 013h
    db 040h,0C3h
    dw leave197
leave197:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup198
    db 000h
setup198:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 01Bh
    db 040h,0C3h
    dw leave198
leave198:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup199
    db 000h
setup199:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave199
leave199:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup200
    db 000h
setup200:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave200
leave200:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup201
    db 000h
setup201:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave201
leave201:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup202
    db 000h
setup202:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave202
leave202:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup203
    db 000h
setup203:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 013h
    db 040h,0C3h
    dw leave203
leave203:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup204
    db 000h
setup204:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 01Bh
    db 040h,0C3h
    dw leave204
leave204:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup205
    db 000h
setup205:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave205
leave205:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup206
    db 000h
setup206:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave206
leave206:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup207
    db 000h
setup207:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave207
leave207:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup208
    db 000h
setup208:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave208
leave208:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup209
    db 000h
setup209:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 013h
    db 040h,0C3h
    dw leave209
leave209:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup210
    db 000h
setup210:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 01Bh
    db 040h,0C3h
    dw leave210
leave210:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup211
    db 000h
setup211:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short211
short211:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup212
    db 000h
setup212:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short212
short212:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup213
    db 000h
setup213:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short213
short213:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup214
    db 000h
setup214:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short214
short214:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup215
    db 000h
setup215:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short215
short215:
    db 0FBh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup216
    db 000h
setup216:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short216
short216:
    db 0FBh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup217
    db 000h
setup217:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short217
short217:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup218
    db 000h
setup218:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short218
short218:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup219
    db 000h
setup219:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short219
short219:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup220
    db 000h
setup220:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short220
short220:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup221
    db 000h
setup221:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short221
short221:
    db 0FBh
    db 040h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup222
    db 000h
setup222:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short222
short222:
    db 0FBh
    db 040h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup223
    db 000h
setup223:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short223
short223:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup224
    db 000h
setup224:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short224
short224:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup225
    db 000h
setup225:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short225
short225:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup226
    db 000h
setup226:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short226
short226:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup227
    db 000h
setup227:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short227
short227:
    db 0FBh
    db 049h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup228
    db 000h
setup228:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short228
short228:
    db 0FBh
    db 049h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup229
    db 000h
setup229:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short229
short229:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup230
    db 000h
setup230:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short230
short230:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup231
    db 000h
setup231:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short231
short231:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup232
    db 000h
setup232:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short232
short232:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup233
    db 000h
setup233:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short233
short233:
    db 0FBh
    db 052h
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup234
    db 000h
setup234:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short234
short234:
    db 0FBh
    db 052h
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup235
    db 000h
setup235:
    db 011h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short235
short235:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup236
    db 000h
setup236:
    db 011h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short236
short236:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup237
    db 000h
setup237:
    db 011h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short237
short237:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup238
    db 000h
setup238:
    db 011h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short238
short238:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0F3h,05Bh,0C3h
    dw setup239
    db 000h
setup239:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short239
short239:
    db 0FBh
    db 05Bh
    db 013h
    db 0F3h,05Bh,0C3h
    dw setup240
    db 000h
setup240:
    db 011h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short240
short240:
    db 0FBh
    db 05Bh
    db 01Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup241
    db 000h
setup241:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave241
leave241:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup242
    db 000h
setup242:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave242
leave242:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup243
    db 000h
setup243:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave243
leave243:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup244
    db 000h
setup244:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave244
leave244:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup245
    db 000h
setup245:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave245
leave245:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup246
    db 000h
setup246:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave246
leave246:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup247
    db 000h
setup247:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave247
leave247:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup248
    db 000h
setup248:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave248
leave248:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup249
    db 000h
setup249:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave249
leave249:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup250
    db 000h
setup250:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave250
leave250:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup251
    db 000h
setup251:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave251
leave251:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup252
    db 000h
setup252:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave252
leave252:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup253
    db 000h
setup253:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave253
leave253:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup254
    db 000h
setup254:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave254
leave254:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup255
    db 000h
setup255:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave255
leave255:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup256
    db 000h
setup256:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave256
leave256:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup257
    db 000h
setup257:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave257
leave257:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup258
    db 000h
setup258:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave258
leave258:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup259
    db 000h
setup259:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave259
leave259:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup260
    db 000h
setup260:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave260
leave260:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup261
    db 000h
setup261:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave261
leave261:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup262
    db 000h
setup262:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave262
leave262:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup263
    db 000h
setup263:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave263
leave263:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup264
    db 000h
setup264:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave264
leave264:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup265
    db 000h
setup265:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave265
leave265:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup266
    db 000h
setup266:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave266
leave266:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup267
    db 000h
setup267:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave267
leave267:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup268
    db 000h
setup268:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave268
leave268:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup269
    db 000h
setup269:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave269
leave269:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup270
    db 000h
setup270:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave270
leave270:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup271
    db 000h
setup271:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short271
short271:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup272
    db 000h
setup272:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short272
short272:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup273
    db 000h
setup273:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short273
short273:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup274
    db 000h
setup274:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short274
short274:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup275
    db 000h
setup275:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short275
short275:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup276
    db 000h
setup276:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short276
short276:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup277
    db 000h
setup277:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short277
short277:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup278
    db 000h
setup278:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short278
short278:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup279
    db 000h
setup279:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short279
short279:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup280
    db 000h
setup280:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short280
short280:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup281
    db 000h
setup281:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short281
short281:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup282
    db 000h
setup282:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short282
short282:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup283
    db 000h
setup283:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short283
short283:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup284
    db 000h
setup284:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short284
short284:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup285
    db 000h
setup285:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short285
short285:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup286
    db 000h
setup286:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short286
short286:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup287
    db 000h
setup287:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short287
short287:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup288
    db 000h
setup288:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short288
short288:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup289
    db 000h
setup289:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short289
short289:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup290
    db 000h
setup290:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short290
short290:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup291
    db 000h
setup291:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short291
short291:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup292
    db 000h
setup292:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short292
short292:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup293
    db 000h
setup293:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short293
short293:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup294
    db 000h
setup294:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short294
short294:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup295
    db 000h
setup295:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short295
short295:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup296
    db 000h
setup296:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short296
short296:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup297
    db 000h
setup297:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short297
short297:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup298
    db 000h
setup298:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short298
short298:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup299
    db 000h
setup299:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short299
short299:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup300
    db 000h
setup300:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short300
short300:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup301
    db 000h
setup301:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave301
leave301:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup302
    db 000h
setup302:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave302
leave302:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup303
    db 000h
setup303:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave303
leave303:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup304
    db 000h
setup304:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave304
leave304:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup305
    db 000h
setup305:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 023h
    db 040h,0C3h
    dw leave305
leave305:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup306
    db 000h
setup306:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 02Bh
    db 040h,0C3h
    dw leave306
leave306:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup307
    db 000h
setup307:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave307
leave307:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup308
    db 000h
setup308:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave308
leave308:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup309
    db 000h
setup309:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave309
leave309:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup310
    db 000h
setup310:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave310
leave310:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup311
    db 000h
setup311:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 023h
    db 040h,0C3h
    dw leave311
leave311:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup312
    db 000h
setup312:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 02Bh
    db 040h,0C3h
    dw leave312
leave312:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup313
    db 000h
setup313:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave313
leave313:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup314
    db 000h
setup314:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave314
leave314:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup315
    db 000h
setup315:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave315
leave315:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup316
    db 000h
setup316:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave316
leave316:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup317
    db 000h
setup317:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 023h
    db 040h,0C3h
    dw leave317
leave317:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup318
    db 000h
setup318:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 02Bh
    db 040h,0C3h
    dw leave318
leave318:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup319
    db 000h
setup319:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave319
leave319:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup320
    db 000h
setup320:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave320
leave320:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup321
    db 000h
setup321:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave321
leave321:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup322
    db 000h
setup322:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave322
leave322:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup323
    db 000h
setup323:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 023h
    db 040h,0C3h
    dw leave323
leave323:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup324
    db 000h
setup324:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 02Bh
    db 040h,0C3h
    dw leave324
leave324:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup325
    db 000h
setup325:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave325
leave325:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup326
    db 000h
setup326:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave326
leave326:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup327
    db 000h
setup327:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave327
leave327:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup328
    db 000h
setup328:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave328
leave328:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup329
    db 000h
setup329:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 023h
    db 040h,0C3h
    dw leave329
leave329:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup330
    db 000h
setup330:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 02Bh
    db 040h,0C3h
    dw leave330
leave330:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup331
    db 000h
setup331:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short331
short331:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup332
    db 000h
setup332:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short332
short332:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup333
    db 000h
setup333:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short333
short333:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup334
    db 000h
setup334:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short334
short334:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup335
    db 000h
setup335:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short335
short335:
    db 0FBh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup336
    db 000h
setup336:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short336
short336:
    db 0FBh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup337
    db 000h
setup337:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short337
short337:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup338
    db 000h
setup338:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short338
short338:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup339
    db 000h
setup339:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short339
short339:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup340
    db 000h
setup340:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short340
short340:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup341
    db 000h
setup341:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short341
short341:
    db 0FBh
    db 040h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup342
    db 000h
setup342:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short342
short342:
    db 0FBh
    db 040h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup343
    db 000h
setup343:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short343
short343:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup344
    db 000h
setup344:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short344
short344:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup345
    db 000h
setup345:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short345
short345:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup346
    db 000h
setup346:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short346
short346:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup347
    db 000h
setup347:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short347
short347:
    db 0FBh
    db 049h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup348
    db 000h
setup348:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short348
short348:
    db 0FBh
    db 049h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup349
    db 000h
setup349:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short349
short349:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup350
    db 000h
setup350:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short350
short350:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup351
    db 000h
setup351:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short351
short351:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup352
    db 000h
setup352:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short352
short352:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup353
    db 000h
setup353:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short353
short353:
    db 0FBh
    db 052h
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup354
    db 000h
setup354:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short354
short354:
    db 0FBh
    db 052h
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup355
    db 000h
setup355:
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short355
short355:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup356
    db 000h
setup356:
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short356
short356:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup357
    db 000h
setup357:
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short357
short357:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup358
    db 000h
setup358:
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short358
short358:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup359
    db 000h
setup359:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short359
short359:
    db 0FBh
    db 05Bh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup360
    db 000h
setup360:
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short360
short360:
    db 0FBh
    db 05Bh
    db 02Bh
    db 0D9h
    db 0F3h,05Bh,0C3h
    dw setup361
    db 000h
setup361:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave361
leave361:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup362
    db 000h
setup362:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave362
leave362:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup363
    db 000h
setup363:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave363
leave363:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup364
    db 000h
setup364:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave364
leave364:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup365
    db 000h
setup365:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave365
leave365:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup366
    db 000h
setup366:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave366
leave366:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup367
    db 000h
setup367:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave367
leave367:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup368
    db 000h
setup368:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave368
leave368:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup369
    db 000h
setup369:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave369
leave369:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup370
    db 000h
setup370:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave370
leave370:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup371
    db 000h
setup371:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave371
leave371:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup372
    db 000h
setup372:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave372
leave372:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup373
    db 000h
setup373:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave373
leave373:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup374
    db 000h
setup374:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave374
leave374:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup375
    db 000h
setup375:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave375
leave375:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup376
    db 000h
setup376:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave376
leave376:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup377
    db 000h
setup377:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave377
leave377:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup378
    db 000h
setup378:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave378
leave378:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup379
    db 000h
setup379:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave379
leave379:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup380
    db 000h
setup380:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave380
leave380:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup381
    db 000h
setup381:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave381
leave381:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup382
    db 000h
setup382:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave382
leave382:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup383
    db 000h
setup383:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave383
leave383:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup384
    db 000h
setup384:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave384
leave384:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup385
    db 000h
setup385:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave385
leave385:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup386
    db 000h
setup386:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave386
leave386:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup387
    db 000h
setup387:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave387
leave387:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup388
    db 000h
setup388:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave388
leave388:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup389
    db 000h
setup389:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 023h
    db 040h,0C3h
    dw leave389
leave389:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup390
    db 000h
setup390:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 0DDh
    db 02Bh
    db 040h,0C3h
    dw leave390
leave390:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup391
    db 000h
setup391:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short391
short391:
    db 0FBh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup392
    db 000h
setup392:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short392
short392:
    db 0FBh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup393
    db 000h
setup393:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short393
short393:
    db 0FBh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup394
    db 000h
setup394:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short394
short394:
    db 0FBh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup395
    db 000h
setup395:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short395
short395:
    db 0FBh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup396
    db 000h
setup396:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short396
short396:
    db 0FBh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup397
    db 000h
setup397:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short397
short397:
    db 0FBh
    db 040h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup398
    db 000h
setup398:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short398
short398:
    db 0FBh
    db 040h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup399
    db 000h
setup399:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short399
short399:
    db 0FBh
    db 040h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup400
    db 000h
setup400:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short400
short400:
    db 0FBh
    db 040h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup401
    db 000h
setup401:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short401
short401:
    db 0FBh
    db 040h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup402
    db 000h
setup402:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short402
short402:
    db 0FBh
    db 040h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup403
    db 000h
setup403:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short403
short403:
    db 0FBh
    db 049h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup404
    db 000h
setup404:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short404
short404:
    db 0FBh
    db 049h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup405
    db 000h
setup405:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short405
short405:
    db 0FBh
    db 049h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup406
    db 000h
setup406:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short406
short406:
    db 0FBh
    db 049h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup407
    db 000h
setup407:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short407
short407:
    db 0FBh
    db 049h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup408
    db 000h
setup408:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short408
short408:
    db 0FBh
    db 049h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup409
    db 000h
setup409:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short409
short409:
    db 0FBh
    db 052h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup410
    db 000h
setup410:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short410
short410:
    db 0FBh
    db 052h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup411
    db 000h
setup411:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short411
short411:
    db 0FBh
    db 052h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup412
    db 000h
setup412:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short412
short412:
    db 0FBh
    db 052h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup413
    db 000h
setup413:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short413
short413:
    db 0FBh
    db 052h
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup414
    db 000h
setup414:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short414
short414:
    db 0FBh
    db 052h
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup415
    db 000h
setup415:
    db 0DDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short415
short415:
    db 0FBh
    db 05Bh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup416
    db 000h
setup416:
    db 0DDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short416
short416:
    db 0FBh
    db 05Bh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup417
    db 000h
setup417:
    db 0DDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short417
short417:
    db 0FBh
    db 05Bh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup418
    db 000h
setup418:
    db 0DDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short418
short418:
    db 0FBh
    db 05Bh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup419
    db 000h
setup419:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short419
short419:
    db 0FBh
    db 05Bh
    db 0DDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup420
    db 000h
setup420:
    db 0DDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short420
short420:
    db 0FBh
    db 05Bh
    db 0DDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup421
    db 000h
setup421:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave421
leave421:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup422
    db 000h
setup422:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave422
leave422:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup423
    db 000h
setup423:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave423
leave423:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup424
    db 000h
setup424:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave424
leave424:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup425
    db 000h
setup425:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave425
leave425:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup426
    db 000h
setup426:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave426
leave426:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup427
    db 000h
setup427:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave427
leave427:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup428
    db 000h
setup428:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave428
leave428:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup429
    db 000h
setup429:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave429
leave429:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup430
    db 000h
setup430:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave430
leave430:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup431
    db 000h
setup431:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave431
leave431:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup432
    db 000h
setup432:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave432
leave432:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup433
    db 000h
setup433:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 049h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave433
leave433:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup434
    db 000h
setup434:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 049h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave434
leave434:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup435
    db 000h
setup435:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 049h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave435
leave435:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup436
    db 000h
setup436:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 049h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave436
leave436:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup437
    db 000h
setup437:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave437
leave437:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup438
    db 000h
setup438:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 049h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave438
leave438:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup439
    db 000h
setup439:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 052h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave439
leave439:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup440
    db 000h
setup440:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 052h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave440
leave440:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup441
    db 000h
setup441:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 052h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave441
leave441:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup442
    db 000h
setup442:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 052h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave442
leave442:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup443
    db 000h
setup443:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave443
leave443:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup444
    db 000h
setup444:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 052h
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave444
leave444:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup445
    db 000h
setup445:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave445
leave445:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup446
    db 000h
setup446:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave446
leave446:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup447
    db 000h
setup447:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave447
leave447:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup448
    db 000h
setup448:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave448
leave448:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup449
    db 000h
setup449:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 023h
    db 040h,0C3h
    dw leave449
leave449:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup450
    db 000h
setup450:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 05Bh
    db 0FDh
    db 02Bh
    db 040h,0C3h
    dw leave450
leave450:
    db 0FBh
    db 0F3h,05Bh,0C3h
    dw setup451
    db 000h
setup451:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short451
short451:
    db 0FBh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup452
    db 000h
setup452:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short452
short452:
    db 0FBh
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup453
    db 000h
setup453:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short453
short453:
    db 0FBh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup454
    db 000h
setup454:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short454
short454:
    db 0FBh
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup455
    db 000h
setup455:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short455
short455:
    db 0FBh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup456
    db 000h
setup456:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short456
short456:
    db 0FBh
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup457
    db 000h
setup457:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short457
short457:
    db 0FBh
    db 040h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup458
    db 000h
setup458:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short458
short458:
    db 0FBh
    db 040h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup459
    db 000h
setup459:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short459
short459:
    db 0FBh
    db 040h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup460
    db 000h
setup460:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short460
short460:
    db 0FBh
    db 040h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup461
    db 000h
setup461:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short461
short461:
    db 0FBh
    db 040h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup462
    db 000h
setup462:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short462
short462:
    db 0FBh
    db 040h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup463
    db 000h
setup463:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short463
short463:
    db 0FBh
    db 049h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup464
    db 000h
setup464:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short464
short464:
    db 0FBh
    db 049h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup465
    db 000h
setup465:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short465
short465:
    db 0FBh
    db 049h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup466
    db 000h
setup466:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short466
short466:
    db 0FBh
    db 049h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup467
    db 000h
setup467:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short467
short467:
    db 0FBh
    db 049h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup468
    db 000h
setup468:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short468
short468:
    db 0FBh
    db 049h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup469
    db 000h
setup469:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short469
short469:
    db 0FBh
    db 052h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup470
    db 000h
setup470:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short470
short470:
    db 0FBh
    db 052h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup471
    db 000h
setup471:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short471
short471:
    db 0FBh
    db 052h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup472
    db 000h
setup472:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short472
short472:
    db 0FBh
    db 052h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup473
    db 000h
setup473:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short473
short473:
    db 0FBh
    db 052h
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup474
    db 000h
setup474:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short474
short474:
    db 0FBh
    db 052h
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup475
    db 000h
setup475:
    db 0FDh
    db 021h,0FFh,0FFh,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short475
short475:
    db 0FBh
    db 05Bh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup476
    db 000h
setup476:
    db 0FDh
    db 021h,000h,000h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short476
short476:
    db 0FBh
    db 05Bh
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup477
    db 000h
setup477:
    db 0FDh
    db 021h,0FFh,0FFh,0FFh
    db 0AFh,037h
    db 040h,0C3h
    dw short477
short477:
    db 0FBh
    db 05Bh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup478
    db 000h
setup478:
    db 0FDh
    db 021h,000h,000h,000h
    db 0AFh,037h
    db 040h,0C3h
    dw short478
short478:
    db 0FBh
    db 05Bh
    db 0FDh
    db 02Bh
    db 0F3h,05Bh,0C3h
    dw setup479
    db 000h
setup479:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short479
short479:
    db 0FBh
    db 05Bh
    db 0FDh
    db 023h
    db 0F3h,05Bh,0C3h
    dw setup480
    db 000h
setup480:
    db 0FDh
    db 021h,056h,034h,012h
    db 0AFh,037h
    db 040h,0C3h
    dw short480
short480:
    db 0FBh
    db 05Bh
    db 0FDh
    db 02Bh
    db 011h
    dw passmsg
    db 00Eh,009h,0CDh,005h,000h
    db 0C3h
    dw done
done:
    db 0FDh,0E1h,0DDh,0E1h,0C9h
startmsg:
    db 049h,04Eh,043h,057h,049h,044h,054h,048h,020h,053h,054h,041h,052h,054h,00Dh,00Ah,024h
passmsg:
    db 049h,04Eh,043h,057h,049h,044h,054h,048h,020h,050h,041h,053h,053h,00Dh,00Ah,024h
