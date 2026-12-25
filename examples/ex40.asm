mov ax, 10
mov bx, 20
mov cx, 30

push ax
push bx
push cx

mov bp, sp

mov ax, [bp]
mov bx, [bp+2]
mov cx, [bp+4]

mov si, 0
mov ax, [bp+si]
add si, 2
mov bx, [bp+si]
add si, 2
mov cx, [bp+si]

nop