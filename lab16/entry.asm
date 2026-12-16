bits 16
section .text.entry
global _start
extern kmain, bss_start, bss_end
_start:
    cli
    mov ax, cs
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov esp, 0xFFF0
    cld

    ; Zero uninitialized C globals.
    mov di, bss_start
    mov cx, bss_end
    sub cx, di
    xor ax, ax
    rep stosb

    ; GCC -m16 uses a 32-bit return address.
    call dword kmain
.stop:
    hlt
    jmp .stop
section .note.GNU-stack noalloc noexec nowrite progbits
