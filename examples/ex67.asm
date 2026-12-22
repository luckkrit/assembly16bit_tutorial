xor ax, ax
mov ds, ax

mov bx, 0x0040

mov ax, [bx]
mov cx, [bx+2]

nop