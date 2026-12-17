mov bx, 0x1000

mov word [bx], 0x1234
mov ax, [bx]

mov word [bx+2], 0x5678

mov byte [bx+1], 0xAB

mov ax, [bx]
mov cx, [bx+1]
mov dx, [bx+2]

nop