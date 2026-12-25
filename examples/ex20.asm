mov bx, 0x1000

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30
mov word [bx+6], 40
mov word [bx+8], 50

mov ax, [bx]
mov cx, [bx+4]
mov dx, [bx+8]

nop