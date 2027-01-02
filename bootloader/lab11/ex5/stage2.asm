bits 16
org 0x8000
    jmp short start
    db 'S2'
start:
    sti
    mov ax, 0x1000
    mov es, ax
    xor bx, bx
    mov ah, 2
    mov al, 8
    mov ch, 0
    mov cl, 3
    mov dh, 0            ; DL passed by stage 1
    int 0x13
    jc failed
    cmp word [es:4], 0x314B ; 'K1'
    jne failed
    cli
    lgdt [gdtr]
    mov eax, cr0
    or eax, 1
    mov cr0, eax
    jmp 0x08:pm_entry
failed:
    mov si, msg
    call puts
    cli
.stop:
    hlt
    jmp .stop
%include "puts.inc"
msg: db 'Kernel read or marker error',13,10,0

bits 32
pm_entry:
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    mov esp, 0x90000
    cld
    mov eax, 0x10000
    jmp eax

align 8, db 0
gdt:
    dq 0
    dq 0x00CF9A000000FFFF
    dq 0x00CF92000000FFFF
gdtr:
    dw gdtr - gdt - 1
    dd gdt
times 512-($-$$) db 0
