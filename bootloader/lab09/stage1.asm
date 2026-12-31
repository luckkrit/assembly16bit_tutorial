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

    mov [drive], dl

    cld
    sti

    mov si, loading
    call puts

    ; Destination buffer

    xor ax, ax
    mov es, ax
    mov bx, 0x8000

    ; Read sector 2

    mov ah, 0x02
    mov al, 1

    mov ch, 0
    mov cl, 2
    mov dh, 0

    mov dl, [drive]

    int 0x13
    jc read_error

    ; Check Stage 2 marker

    cmp word [0x8002], 0x3253
    jne bad_stage

    ; Transfer control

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

drive:
    db 0

; 13 = 0x0D (\r), 10 = 0x0A (\n)

loading:
    db 'Stage 1 - reading sector 2', 13, 10, 0

failed:
    db 'Disk read error', 13, 10, 0

missing:
    db 'Stage 2 marker missing', 13, 10, 0

times 510-($-$$) db 0
dw 0xAA55