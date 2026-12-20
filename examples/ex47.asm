mov ax, 10
mov bx, 20

cmp ax, bx
jne else_block

mov cx, 1
jmp done

else_block:
    mov cx, 0

done:
    nop