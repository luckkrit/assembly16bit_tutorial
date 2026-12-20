mov ax, 0
mov cx, 5

repeat:
    add ax, cx

    dec cx
    jnz repeat

nop