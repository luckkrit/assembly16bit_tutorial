; บังคับให้ DF = 0 (อ่านเดินหน้า: SI++)
cld                 

; ให้ SI ชี้ไปยังตัวอักษรตัวแรกของข้อความ
mov si, message     

print_loop:
    ; อ่าน [ds:si] ใส่ AL 
    ; แล้วขยับ SI ไปตัวถัดไปอัตโนมัติ
    lodsb           

    ; ตรวจว่า AL เป็น 0 (จบสตริง) หรือไม่
    test al, al     
    ; ถ้า ZF = 1 (AL == 0)
    ; ให้จบการทำงาน
    jz done         

    ; BIOS Teletype output
    mov ah, 0x0E    
    mov bh, 0
    int 0x10

    jmp print_loop
message:
    db 'Operating Systems', 0

done:
    nop