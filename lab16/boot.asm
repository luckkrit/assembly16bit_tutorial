bits 16
org 0x7C00
    jmp 0:start

start:
    cli
    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ds, ax
    mov es, ax
    cld
    sti

    ; BIOS supplied DL. Read sectors 2..17 on track 0 into 1000:0000.
    mov ax, 0x1000
    mov es, ax
    xor bx, bx
    mov ah, 0x02
    mov al, 16
    mov ch, 0
    mov cl, 2
    mov dh, 0
    int 0x13
    jc disk_error
    jmp 0x1000:0

disk_error:
    ; BIOS text screen only. Run make screen to see E.
    mov ax, 0x0E45
    xor bx, bx
    int 0x10
    cli
.stop:
    hlt
    jmp .stop

times 510-($-$$) db 0
dw 0xAA55
