; hw1
mov ax, 5
mov bx, 10
mov cx, 0

cmp ax, bx
jl greater

add cx, 5
jmp done

greater:
    add cx, 10

done:
    inc cx
    nop

; hw 2

mov al, 0x80
mov bl, 0x7F

mov cx, 0
mov dx, 0

cmp al, bl
jb below

inc cx

below:
    cmp al, bl
    jl less

    inc dx

less:
    nop


; hw 3
mov ax, 0
mov bx, 2
mov cx, 10

even:
    add ax, bx
    add bx, 2
    loop even

nop

; hw 3 (2)

mov ax, 0
mov bx, 2
mov cx, 10

even2:
    add ax, bx
    add bx, 2
    dec cx     ; zf จะยังเป็น 0 จนกว่า cx จะเหลือ 0 
    jnz even2  ; ดูจากคำสั่งก่อนหน้า  

nop

; hw 3 (3)

mov ax, 0
mov bx, 2

even3:
    add ax, bx
    add bx, 2
    cmp bx, 20
    jle even3

nop

; hw 3 (4)

mov ax, 0
mov bx, 2

even4:
    add ax, bx
    add bx, 2
    cmp bx, 20
    jbe even4

nop

; hw 3 (5)

mov ax, 0
mov bx, 2
mov cx, 10

even5:
    add ax, bx
    add bx, 2
    dec cx
    cmp cx, 0
    jg even5

nop


; hw 4

mov ax, 0x1000
mov ds, ax

mov bx, 0x0100
mov word [bx], 15
mov word [bx+2], 32
mov word [bx+4], 8
mov word [bx+6], 50
mov word [bx+8], 27

xor ax, ax
mov si, ax
mov cx, ax

find_max:
    cmp ax, [bx+si]
    jb set_max
    add si, 2
    cmp si, 8
    jbe find_max
    jmp done2

set_max:
    mov ax, [bx+si]
    add si, 2
    cmp si, 8
    jbe find_max
    jmp done2

done2:
    nop


; hw 4 (2)

mov ax, 0x1000
mov ds, ax

mov bx, 0x0100
mov word [bx], 15
mov word [bx+2], 32
mov word [bx+4], 8
mov word [bx+6], 50
mov word [bx+8], 27
xor si, si
mov ax, [bx]

next_item:
    cmp si, 8
    je done3
    add si, 2

    cmp ax, [bx+si]
    jg next_item
    mov ax, [bx+si]
    jmp next_item

done3:
    nop
