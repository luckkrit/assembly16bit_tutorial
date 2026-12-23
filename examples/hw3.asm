sti

init:
    mov si, menu
    call print_loop

    call read_loop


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

done_read_loop:


    mov ah, 0x0E
    mov al, 0x0D
    mov bh, 0
    int 0x10

    mov ah, 0x0E
    mov al, 0x0A
    mov bh, 0
    int 0x10

    pop ax
    cmp al, '1'
    mov si, message1
    je print_loop

    cmp al, '2'
    mov si, message2
    je print_loop

    jne init 

    ret

menu:
    db 'Please select: ', 0 

message1:
    db 'You select 1',0x0D, 0x0A, 0 

message2:
    db 'You select 2',0x0D, 0x0A, 0 

done_print_message:
    ret

done:
    cli
    nop