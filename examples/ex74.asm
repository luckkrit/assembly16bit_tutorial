sti

read_loop:

    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je done

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    jmp read_loop

done:
    cli
    nop