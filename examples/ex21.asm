mov bx, 0x1000

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30

mov si, 0
mov ax, [bx+si]

add si, 2
mov cx, [bx+si]

add si, 2
mov dx, [bx+si]

nop