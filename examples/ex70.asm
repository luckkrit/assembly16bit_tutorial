mov ah, 0x0E
mov al, 'H'
mov bh, 0

int 0x10

mov ah, 0x0E
mov al, 'I'
mov bh, 0

int 0x10

nop