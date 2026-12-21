mov ax, 10
mov bx, 20
mov cx, 30

call sum_three

mov dx, ax

jmp done

sum_three:

    add ax, bx
    add ax, cx
    ret

done:
    nop