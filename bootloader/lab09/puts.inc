; DS:SI points at a zero-terminated string. Clobbers AX, BX, SI.
puts:
    cld
.next:
    lodsb
    test al, al
    jz .done
    out 0xE9, al          ; QEMU debug console -> terminal
    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10              ; BIOS -> VGA
    jmp .next
.done:
    ret
