bits 16
org 0x7C00

    jmp 0x0000:start
start:
    cli
    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ds, ax
    mov es, ax
    mov [drive], dl       ; BIOS boot drive
    cld
    sti

    mov si, loading
    call puts

    xor ax, ax
    mov es, ax
    mov bx, 0x8000        ; ES:BX = destination
    mov ah, 0x02          ; BIOS read sectors
    mov al, 1
    mov ch, 0
    mov cl, 2             ; sector number starts at 1
    mov dh, 0
    mov dl, [drive]
    int 0x13
    jc read_error

    cmp word [0x8002], 0x3253  ; 'S','2' after short jump
    jne bad_stage
    mov dl, [drive]
    jmp 0x0000:0x8000

read_error:
    mov si, failed
    jmp report
bad_stage:
    mov si, missing
report:
    call puts
    cli
.halt:
    hlt
    jmp .halt

%include "puts.inc"
drive:   db 0
loading: db 'Stage 1 - reading sector 2', 13, 10, 0
failed:  db 'Disk read error', 13, 10, 0
missing: db 'Stage 2 marker missing', 13, 10, 0

times 510-($-$$) db 0
dw 0xAA55
