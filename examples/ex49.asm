mov al, 0xFF
mov bl, 0x01

mov cx, 0
mov dx, 0

cmp al, bl

ja unsigned_greater
jmp check_signed

unsigned_greater:
    mov cx, 1

check_signed:
    cmp al, bl

    jg signed_greater
    jmp done

signed_greater:
    mov dx, 1

done:
    nop