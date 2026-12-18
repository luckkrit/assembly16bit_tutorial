mov ax, 0x2000
mov ds, ax

mov bx, 0x1000

mov word [bx], 0x1234

mov cx, [bx]

nop