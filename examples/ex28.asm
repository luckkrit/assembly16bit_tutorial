mov ax, 0x1000
mov ds, ax

mov ax, 0x1001
mov es, ax

mov bx, 0x0020
mov di, 0x0010

mov word [ds:bx], 0x1234

mov cx, [es:di]

mov word [es:di], 0xABCD

mov dx, [ds:bx]

nop