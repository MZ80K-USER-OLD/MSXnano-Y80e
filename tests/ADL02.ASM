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
        db 0edh,06eh ; LD A,MB
        db 040h,0c3h
        dw shortcode
shortcode:
        ei
        cp 0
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
        db 'ADL02: MB read, reset MB=00. START',13,10,36
passmsg:
        db 'ADL02 PASS: MB read returned 00',13,10,36
failmsg:
        db 'ADL02 FAIL: unexpected MB value',13,10,36
