sti

init:
    mov cx, 0
    mov si, menu
    call print_loop

    call read_loop

    cmp dl, '1'
    je addition


    jmp done

print_loop:

    mov al, [si]

    cmp al, 0
    je done_print_message

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    inc si

    jmp print_loop



read_loop:

    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je done_read_loop
    push ax

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    jmp read_loop

new_line:
    mov ah, 0x0E
    mov al, 0x0D
    mov bh, 0
    int 0x10

    mov ah, 0x0E
    mov al, 0x0A
    mov bh, 0
    int 0x10

    ret

done_read_loop:


    call new_line

    pop ax

    cmp al, '1'
    mov dx, ax
    mov si, message1
    je print_loop

    cmp al, '2'
    mov dx, ax
    mov si, message2
    je print_loop

    jne init 

    ret

menu:
    db 'Please select: ', 0 

message1:
    db 'You select 1, Addition numbers',0x0D, 0x0A, 0 

message2:
    db 'You select 2, Subtraction numbers',0x0D, 0x0A, 0 

a:
    db 'A = ', 0 

b:
    db 'B = ', 0 

read_a:

    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je done_read_a
    push ax

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    jmp read_a

done_read_a:
    pop cx
    sub cl, '0'
    ret

read_b:

    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je done_read_b
    push ax

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    jmp read_b

done_read_b:
    pop dx
    sub dl, '0'
    ret

addition:
    mov si, a
    call print_loop
    call read_a

    call new_line

    mov si, b
    call print_loop
    call read_b

    call new_line

    add cl, dl

    mov si, addition_message
    call print_loop

    mov ah, 0x0E
    add cl, '0'
    mov al, cl
    mov bh, 0
    int 0x10

    call new_line

    jmp done

addition_message:
    db 'A + B = ', 0 


done_print_message:
    ret

done:
    cli
    nop