        org 0100h
        ld de,startmsg
        ld c,9
        call 0005h
        di
        db 05bh
        jp longcode
        db 0
longcode:
        xor a
        db 0edh,06dh ; LD MB,A
        ld a,05ah
        db 0edh,06eh ; LD A,MB
        db 040h
        jp shortcode
shortcode:
        ei
        or a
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
        db 'ADL03: MB same-value write. START',13,10,36
passmsg:
        db 'ADL03 PASS: MB=00 after write',13,10,36
failmsg:
        db 'ADL03 FAIL: unexpected MB value',13,10,36
