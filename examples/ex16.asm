mov word [0x1000], 10
mov word [0x1002], 20

mov ax, [0x1000]
mov bx, [0x1002]

add ax, bx

mov [0x1004], ax

nop