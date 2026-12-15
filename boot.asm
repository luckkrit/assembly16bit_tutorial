bits 16
section .text

global entry, lesson, finished

entry:
    jmp 0:start

start:
    cli

    ; Initialize segment registers
    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ds, ax
    mov es, ax

    ; Initialize general-purpose registers
    xor bx, bx
    xor cx, cx
    xor dx, dx

    ; Initialize index and base registers
    xor si, si
    xor di, di
    xor bp, bp

    ; Clear direction flag
    cld

lesson:
    %include "main.asm"

finished:
    hlt
    jmp finished

; Boot sector padding and signature
times 510-($-$$) db 0
dw 0xAA55