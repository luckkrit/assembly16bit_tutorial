mov ax, 4

call sum

mov cx, ax

jmp done

sum:

    cmp ax, 0
    je base_case

    push ax

    dec ax
    call sum

    pop bx

    add ax, bx

    ret

base_case:

    mov ax, 0
    ret

done:
    nop