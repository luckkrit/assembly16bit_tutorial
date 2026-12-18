mov ax, 0x1000
mov ds, ax

mov ax, 0x2000
mov es, ax

mov bx, 0x0010

mov word [ds:bx], 0xAAAA
mov word [es:bx], 0xBBBB

mov cx, [ds:bx]
mov dx, [es:bx]

nop