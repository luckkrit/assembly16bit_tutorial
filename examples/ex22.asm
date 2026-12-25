mov bx, 0x1000

mov word [bx], 5

mov ax, 0x1234

mov [bx], al    ; 8 bits
mov [bx], ax    ; 16 bits

mov word [bx], 0x5678

mov al, [bx]    ; 8 bits
mov ax, [bx]    ; 16 bits

nop