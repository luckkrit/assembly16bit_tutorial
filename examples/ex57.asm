mov ax, 0x1000
mov ds, ax

mov bx, 0x0100

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30
mov word [bx+6], 40
mov word [bx+8], 50

mov ax, 0
mov si, 0
mov cx, 5

sum_loop:

    add ax, [bx+si]

    add si, 2

    loop sum_loop

nop