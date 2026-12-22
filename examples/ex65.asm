mov ax, 20

call function_a

mov cx, ax

jmp done

function_a:

    call function_b

    add ax, 10
    ret

function_b:

    add ax, 5
    ret

done:
    nop