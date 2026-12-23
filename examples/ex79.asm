cli

xor ax, ax
mov ds, ax

; Save original vector

mov ax, [0x0180]
mov [old_offset], ax

mov ax, [0x0182]
mov [old_segment], ax

; Install handler

mov word [0x0180], service_handler

mov ax, cs
mov [0x0182], ax

; Service 1: Addition

mov bx, 20
mov cx, 5

mov ah, 0x01
int 0x60

mov si, dx

; Service 2: Subtraction

mov ah, 0x02
int 0x60

mov di, dx

; Service 3: Increment

mov ah, 0x03
int 0x60

; Restore original vector

mov ax, [old_offset]
mov [0x0180], ax

mov ax, [old_segment]
mov [0x0182], ax

jmp done

service_handler:

    cmp ah, 0x01
    je service_add

    cmp ah, 0x02
    je service_sub

    cmp ah, 0x03
    je service_inc

    mov dx, 0xFFFF
    iret

service_add:

    mov dx, bx
    add dx, cx
    iret

service_sub:

    mov dx, bx
    sub dx, cx
    iret

service_inc:

    mov dx, bx
    inc dx
    iret

old_offset:
    dw 0

old_segment:
    dw 0

done:
    nop