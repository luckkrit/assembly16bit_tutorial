mov ax, 0x1000
mov ds, ax
mov bx, 0x0020
mov byte [bx], 0x41
mov al, [bx]
nop                     ; Stop here and inspect AL
