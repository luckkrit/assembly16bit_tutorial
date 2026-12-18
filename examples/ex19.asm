mov bx, 0x1000

mov word [bx], 10

add bx, 2
mov word [bx], 20

add bx, 2
mov word [bx], 30

mov bx, 0x1000

mov ax, [bx]

add bx, 2
mov cx, [bx]

add bx, 2
mov dx, [bx]

nop