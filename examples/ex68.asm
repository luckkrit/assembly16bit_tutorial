xor ax, ax
mov ds, ax

; INT 0x10 - Video
mov ax, [0x0040]
mov bx, [0x0042]

; INT 0x13 - Disk
mov cx, [0x004C]
mov dx, [0x004E]

; INT 0x16 - Keyboard
mov si, [0x0058]
mov di, [0x005A]

nop