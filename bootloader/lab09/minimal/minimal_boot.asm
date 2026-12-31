bits 16
org 0x7C00

start:

    cli

    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ds, ax

    sti

    mov ah, 0x0E
    mov al, 'H'
    mov bh, 0

    int 0x10

    mov ah, 0x0E
    mov al, 'I'
    mov bh, 0

    int 0x10

stop:

    cli
    hlt
    jmp stop

times 510-($-$$) db 0

dw 0xAA55