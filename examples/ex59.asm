mov ax, 5
mov bx, 3

call addition

mov cx, ax

jmp done

addition:

    add ax, bx
    ret

done:
    nop