mov al, 'H'
call print_char

mov al, 'I'
call print_char

mov al, '!'
call print_char

jmp done

print_char:

    push ax
    push bx

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    pop bx
    pop ax

    ret

done:
    nop