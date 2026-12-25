mov ax, 100
mov bx, 200

push ax
push bx

mov ax, 5
mov bx, 10

add ax, bx
mov cx, ax

pop bx
pop ax

nop