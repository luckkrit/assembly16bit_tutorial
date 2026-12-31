bits 16
org 0x8000

    jmp short start

    db 'S2'

start:

    cli
    cld

    mov si, real_msg

.print:

    lodsb

    test al, al
    jz switch_mode

    out 0xE9, al

    jmp .print

; ---------------------------------
; Switch to Protected Mode
; ---------------------------------

switch_mode:

    lgdt [gdtr]

    mov eax, cr0

    or eax, 1

    mov cr0, eax

    jmp 0x08:pm_entry

; ---------------------------------
; 32-bit Protected Mode
; ---------------------------------

bits 32

pm_entry:

    mov ax, 0x10

    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ss, ax
    mov esp, 0x90000

    mov esi, pm_msg

    call print32

    mov eax, 0x12345678

    push eax
    pop ebx

done:

    hlt
    jmp done

; ---------------------------------
; 32-bit Print Procedure
; ---------------------------------

print32:

    lodsb

    test al, al
    jz .return

    out 0xE9, al

    jmp print32

.return:

    ret

; ---------------------------------
; Global Descriptor Table
; ---------------------------------

align 8, db 0

gdt:

    dq 0

    dq 0x00CF9A000000FFFF

    dq 0x00CF92000000FFFF

gdt_end:

gdtr:

    dw gdt_end - gdt - 1
    dd gdt

; ---------------------------------
; Messages
; ---------------------------------

real_msg:

    db 'Stage 2 - Real Mode', 13, 10, 0

pm_msg:

    db 'Stage 2 - 32-bit Protected Mode', 13, 10, 0

times 512-($-$$) db 0