puts:

    cld

.next:

    lodsb

    test al, al
    jz .done

    out 0xE9, al

    mov ah, 0x0E
    mov bx, 0x0007

    int 0x10

    jmp .next

.done:

    ret