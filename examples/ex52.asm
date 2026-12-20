mov ax, 0
mov bx, 1

do_loop:

    add ax, bx
    inc bx

    cmp bx, 5
    jle do_loop

nop