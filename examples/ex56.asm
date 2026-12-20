mov ax, 0
mov cx, 0

jcxz done

repeat:
    inc ax
    loop repeat

done:
    nop