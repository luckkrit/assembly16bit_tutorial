mov ax, 5
mov bx, 10

call addition

mov cx, ax

mov ax, 20
mov bx, 30

call addition

mov dx, ax

jmp done

addition:

    add ax, bx
    ret

done:
    nop