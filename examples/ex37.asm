mov ax, 10
mov bx, 20

xchg ax, bx

mov bx, 0x1000
mov word [bx], 10
mov word [bx+2], 20
; xchg [bx], [bx+2] ; not allow


nop