cli

xor ax, ax
mov ds, ax

; Save original interrupt vector

mov ax, [0x0180]
mov [old_offset], ax

mov ax, [0x0182]
mov [old_segment], ax

; Install our interrupt handler

mov word [0x0180], my_interrupt
mov ax, cs
mov [0x0182], ax

; Test interrupt

mov ax, 10

int 0x60
int 0x60
int 0x60

mov cx, ax

; Restore original interrupt vector

mov bx, [old_offset]
mov [0x0180], bx

mov bx, [old_segment]
mov [0x0182], bx

jmp done

my_interrupt:

    inc ax
    iret

old_offset:
    dw 0

old_segment:
    dw 0

done:
    nop