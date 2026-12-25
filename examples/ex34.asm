mov ax, 0x1111
mov bx, 0x2222
mov cx, 0x3333

push ax
push bx

pop dx     ; 0x2222

push cx    ; replace 0x2222 with 0x3333
           ; look at SP, the offset is the same address

nop