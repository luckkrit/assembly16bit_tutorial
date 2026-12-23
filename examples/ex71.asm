mov ah, 0x0E
mov bh, 0

mov al, 'A'
int 0x10

mov al, 0x0D
int 0x10

mov al, 0x0A ; if remove this, 
int 0x10     ; it will replace A

mov al, 'B'
int 0x10

nop