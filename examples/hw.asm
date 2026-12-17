; 1
mov ax, 0x1234 ; -exec p/x $ax
mov ah, 0x56 ; -exec p/x $ax
mov al, 0x78 ; -exec p/x $ax
mov ah, 0xAB ; -exec p/x $ax
mov al, ah ; -exec p/x $ax
nop

; 2
mov ax, 0x1234
mov bx, 0x1000
mov word [bx], ax
mov ah, [bx]
mov al, [bx+1]

nop

; 3
mov ax, 0x1234
mov bx, 0xabcd
mov ch, ah
mov cl, bl
mov dh, bh
mov dl, al

nop

; 4
mov ax, 10 ; ax = 0x000a, bx = ??
mov bx, 5  ; ax = 0x000a, bx = 0x0005
add ax, bx ; ax = 0x000f, bx = 0x0005
sub bx, 2  ; ax = 0x000f, bx = 0x0003
add ax, bx ; ax = 0x0012, bx = 0x0003
inc ax     ; ax = 0x0013, bx = 0x0003
dec bx     ; ax = 0x0013, bx = 0x0002
xor ax, ax ; ax = 0x0000, bx = 0x0002

nop


; 5
mov ax, 10
mov bx, 20
mov cx, 5
mov word [0x1000], ax
mov dx, [0x1000]
add dx, bx
sub dx, cx

nop


; 6
; case 1
mov ax, 0xffff
add ax, 1

nop   ; ax = 0x0000

; case 2
mov ax, 0x12ff
add al, 1

nop   ; ax = 0x1200


mov ax, 0x12ff
add ax, 1

nop   ; ax = 0x1300


; 6.1 ax = 0x0000, ax = 0x1200, ax = 0x1300 
; 6.2 กรณีอันที่ 1 เกิด carry
; 6.3 กรณีอันที่ 2 เกิด carry แต่ CPU ไม่นำ carry ไปบวก AH ให้, กรณีที่ 3 เกิดการทดจริง แต่ไม่เกินบิต 15 เลยไม่เกิด cf กับ of

; 7
mov bx, 0x1000 ; bx = 0x1000
mov word [bx], 0x1234

mov ax, bx   ; ax = 0x1234
mov cx, [bx] ; cx = 0x1000
mov dx, ax   ; dx = 0x1234

; 7.1 ax = 0x1234
; 7.2 bx = 0x1000
; 7.3 cx = 0x1000
; 7.4 dx = 0x1234
; 7.5 [0x1000] = 0x1234
; 7.6 mov ax, bx จะได้ value นั่นก็คือ 0x1000 
;     ส่วน mov cx, [bx] จะได้ value ของ address 
;     [0x1000] 0x1234


; 8

mov bx, 0x1000

mov word [bx],   0x1234
mov word [bx+2], 0xABCD
mov word [bx+4], 0x5678

nop

; 8.1 0x1000:	0x34	0x12	0xcd	0xab	0x78	0x56
; 8.2 0x1000:	0x1234	0xabcd	0x5678


; 9

mov word [0x1000], 0x1234
mov word [0x1002], 0xABCD

mov si, 0x2000
mov bx, 0x2002
mov cx, [0x1000]
mov dx, [0x1002]
mov word [si], cx
mov word [bx], dx

nop

; mov [0x2000], [0x1000] จะใช้ไม่ได้ เพราะไม่สามารถ copy memory to memory โดยตรงได้ ต้องผ่าน register
; -exec x/2xh 0x2000
; 0x2000:	0x1234	0xabcd

; 10

mov bx, 0x1000
mov word [bx], 10
mov word [bx+2], 20
mov word [bx+4], 30
mov word [bx+6], 40
mov ax, [bx]
mov cx, [bx+2]
mov dx, [bx+4]
mov si, [bx+6]
mov di, bx
add di, 8
mov word [di], ax
add [di], cx
add [di], dx
add [di], si 

nop

; 0x1000 = 10
; 0x1002 = 20
; 0x1004 = 30
; 0x1006 = 40
; 0x1008 = 0x64 = 100

; 11
mov word [0x1000], 10 
mov word [0x1002], 20 
mov bx, 0x1000 ; p = &x , bx = p
mov si, 0x1002 ; q = &y , si = q

; *p = *p + *q
mov ax, [bx]
add ax, [si]
mov [bx], ax

; *q = *p - *q
mov ax, [bx]
sub ax, [si]
mov [si], ax

nop

; 11.1 x = 30, y = 10
; 11.2 BX = 20, SI = 10 มีการเปลี่ยนค่าทั้งคู่
; 11.3 [bx] = *x
; 11.4 bx = 0x1000 ส่วน [bx] = 20 ต่างกันตรงทีอันแรกจะเก็บตำแหน่งของ memory ส่วนอันที่ 2 จะได้ค่าที่ตำแหน่งของ memory ที่ bx ถืออยู่

; 12

mov bx, 0x1000

mov word [bx], 1
mov word [bx+2], 20
mov word [bx+4], 3
mov word [bx+6], 0

mov ax, [bx]
mov si, [bx+2]
mov cx, [bx+4]
mov dx, [bx+6]

sub si, 5
add cx, 1
add dx, 10
mov word [bx+2], si
mov word [bx+4], cx
mov word [bx+6], dx

nop

; -exec x/4uh 0x1000
; 0x1000:	1	15	4	10


;;;;;

; 1

; A
mov ax, 0x347F
add al, 1
nop ; ax = 0x3480, ah = 34, al = 80, CF = 0, OF = 1 (signed overflow)

; B
mov ax, 0x34FF
add al, 1
nop ; ax = 0x3400, ah = 34, al = 00, CF = 1, OF = 0

; C
mov ax, 0x34FF
add ax, 1
nop ; ax = 0x3500, ah = 35, al = 00, CF = 0, OF = 0

; D
mov ax, 0x7FFF
add ax, 1
nop ; ax = 0x8000, ah = 80, al = 00, CF = 0, OF = 1 (signed overflow)

; E
mov ax, 0x8000
add ax, 0x8000
nop ; ax = 0x0000, ah = 00, al = 00, CF = 1, OF = 1 (signed overflow)

; ในกรณี E, CF จะกลายเป็น 1 เพราะบิตซ้ายสุด เป็น 1 ทั้งคู่ บวกกันแล้วได้ 0 เกิด carry 1 แต่บิตมันไม่พอเก็บ และเลข 2 อันนี้เป็นจำนวนติดลบ เลยทำให้เกิด overflow เมื่อบวกกัน แล้วกลายเป็นบวก


; 2

mov word [0x1000], 0x2000
mov word [0x2000], 0x3456
mov word [0x3000], 0xABCD

mov bx, 0x1000

mov ax, bx
mov cx, [bx]
mov si, cx
mov dx, [si]

mov [bx], dx
mov di, [bx]

nop 
; 2.1
; ax = 0x1000, 
; bx = 0x1000, 
; cx = 0x2000, 
; si = 0x2000, 
; dx = 0x3456, 
; di = 0x3456

; 2.2
; Address   Before     After
; 0x1000    0x2000     0x3456
; 0x2000    0x2000     0x2000
; 0x3000    0x3000     0x3000

; 2.3
; mov ax, bx   copy ค่า bx ให้ ax 
; mov cx, [bx] copy ค่าใน memory ที่ตำแหน่ง[bx] ให้ cx
; mov[bx], dx  copy ค่า dx ให้ memory ที่ตำแหน่ง[bx] 

; 2.4
; mov si, cx   -> mov si, bx ค่า dx กับ di จะเหมือนกัน


; 3

; convert c to assembly

; uint16_t x = 15;
; uint16_t y = 25;
; uint16_t z = 40;

; uint16_t *p = &x;
; uint16_t *q = &y;

; *p = *p + *q;

; q = &z;

; *q = *q - *p;

; p = q;

; *p = *p + 10;

mov word [0x1000], 15 ; x
mov word [0x1002], 25 ; y
mov word [0x1004], 40 ; z

mov bx, 0x1000 ; *p
mov si, 0x1002 ; *q

; *p = *p + *q
mov ax, [bx]
add ax, [si]
mov [bx], ax

; q = &z
mov si, 0x1004

; *q = *q - *p;
mov ax, [si]
sub ax, [bx]
mov [si], ax

; p = q
mov bx, si

; *p = *p + 10;
mov ax, [bx]
add ax, 10
mov [bx], ax


