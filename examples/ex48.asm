mov ax, 10
mov bx, 10

cmp ax, bx
jne else_block

mov cx, 1

else_block:
    mov cx, 0

done:
    nop