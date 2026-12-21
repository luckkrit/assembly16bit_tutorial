mov ax, 10
mov bx, 100

call double_value

mov cx, ax

jmp done

double_value:

    push bx
    push dx

    mov bx, 2
    mul bx

    pop dx
    pop bx

    ret

done:
    nop