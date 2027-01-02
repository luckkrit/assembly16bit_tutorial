bits 32
section .entry progbits alloc exec nowrite
global _start, after_c
extern kmain, __bss_start, __bss_end
_start:
    jmp short init
    dw 0
    db 'K1'
init:
    cld
    xor eax, eax
    mov edi, __bss_start
    mov ecx, __bss_end
    sub ecx, edi
    rep stosb
    call kmain
after_c:
    cli
.halt:
    hlt
    jmp .halt
section .note.GNU-stack noalloc noexec nowrite progbits
