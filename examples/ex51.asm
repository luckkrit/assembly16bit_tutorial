mov ax, 0
mov bx, 1

while_loop:

    cmp bx, 5
    jg done

    add ax, bx
    inc bx

    jmp while_loop

done:
    nop