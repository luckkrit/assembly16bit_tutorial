mov ax, 10
mov bx, 20

push bx            ; b
push ax            ; a

call addition

add sp, 4

mov cx, ax

jmp done

addition:

    push bp
    mov bp, sp

    mov ax, [bp+4]
    add ax, [bp+6]

    pop bp
    ret

done:
    nop