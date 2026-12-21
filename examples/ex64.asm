mov ax, 10
mov bx, 20

push bx
push ax

call calculate

add sp, 4

mov cx, ax

jmp done

calculate:

    push bp
    mov bp, sp

    sub sp, 4

    mov ax, [bp+4]
    add ax, [bp+6]

    mov [bp-2], ax

    mov ax, [bp-2]
    add ax, 5

    mov [bp-4], ax

    mov ax, [bp-4]

    mov sp, bp
    pop bp

    ret

done:
    nop