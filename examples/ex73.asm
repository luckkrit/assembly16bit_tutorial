mov si, message

print_loop:

    mov al, [si]

    cmp al, 0
    je done

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    inc si

    jmp print_loop

message:
    db 'HELLO WORLD', 0 
    ; , 0 คือ NULL ต้องใส่

done:
    nop