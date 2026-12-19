        org 0100h
        ld de,startmsg
        ld c,9
        call 0005h
        di
        ld a,05ah
        db 05bh,0c3h
        dw longcode
        db 0
longcode:
        inc a
        db 040h,0c3h
        dw shortcode
shortcode:
        ei
        cp 05bh
        jp nz,fail
        ld de,passmsg
        ld c,9
        call 0005h
        ret
fail:
        ld de,failmsg
        ld c,9
        call 0005h
        ret
startmsg:
        db 'ADL01: JP.LIL / JP.SIS. START',13,10,36
passmsg:
        db 'ADL01 PASS: returned, A=5B',13,10,36
failmsg:
        db 'ADL01 FAIL: unexpected A',13,10,36
