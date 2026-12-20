mov ax, 0
mov cx, 5

repeat:

    add ax, cx

    loop repeat ; DEC cx then check if not zero

nop