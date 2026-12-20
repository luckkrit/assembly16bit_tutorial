mov ax, 0x1000
mov ds, ax

mov bx, 0x0100
mov word [bx], 0x5678

mov ax, 0x1010
mov ds, ax

mov si, 0x0000
mov cx, [si]

mov ax, 0x100F
mov ds, ax

mov di, 0x0010
mov dx, [di]

nop