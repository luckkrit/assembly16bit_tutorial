mov ax, 0x2000
mov ds, ax

mov bx, 0x0100
mov si, 0x0004

mov word [bx+si+2], 0x1234

lea cx, [bx+si+2] ; 20106 -> cx

mov dx, [bx+si+2]

nop