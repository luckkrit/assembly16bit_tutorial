mov ax, 0x1234
mov bx, 0x5678
mov cx, 0xABCD
        ; SP = 0x7C00
push ax ; SP = 0x7BFE
push bx ; SP = 0x7BFC
push cx ; SP = 0x7BFA

nop     