bits 16
section .text
global entry, lesson, finished
entry:
    jmp 0:start
start:
    cli
    xor ax, ax
    mov ss, ax
    mov sp, 0x7c00
    mov ds, ax
    mov es, ax
    xor bx, bx
    xor cx, cx
    xor dx, dx
    cld
lesson:
%include "main.asm"
finished:
    hlt
    jmp finished
times 510-($-$$) db 0
dw 0xaa55
