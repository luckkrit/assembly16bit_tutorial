mov ax, 0x1000
mov ds, ax

mov ax, 0x2000
mov es, ax

mov bx, 0x0100

mov word [bx], 100
mov word [es:bx], 200

mov ax, [bx]
mov cx, [ds:bx]
mov dx, [es:bx]

nop