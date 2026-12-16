# ทดลองบูต C Kernel แบบ 16-bit บน QEMU

ใช้ Ubuntu x86-64 หรือ GitHub Codespaces เปิด Terminal ในโฟลเดอร์ที่มี Makefile

```bash
sudo apt update
sudo apt install -y nasm gcc-multilib binutils make qemu-system-x86
make run
```

เมื่อเห็น Hello from C Kernel! และ Input: ลองพิมพ์ ABC แล้วกด Enter
ตัวอักษรที่เห็นมาจาก serial_getc และ serial_putc ใน kernel.c
กด Ctrl+A ปล่อย แล้วกด X เพื่อออกจาก QEMU
โปรแกรมนี้สะท้อนทีละไบต์ ยังไม่มีการแก้ไขบรรทัดหรือประมวลผลคำสั่ง
การรอแบบ polling อาจใช้ CPU สูง ให้ปิด QEMU หลังทดลอง

## ลำดับการทำงาน

1. BIOS โหลด boot.asm ที่ 0000:7C00 โค้ดเก็บ DL ไว้โดยไม่แก้ไข และใช้ INT 13h อ่าน 16 sectors เริ่ม sector 2 จาก floppy image 1.44 MB
2. far jump ไป 1000:0000 หรือ physical 0x10000 ตรงกับต้น kernel.bin
3. linker.ld วาง _start ที่ offset 0 ส่วน entry.asm ตั้ง DS, ES, SS ให้เท่ากับ CS ตั้ง ESP และล้าง .bss แล้วใช้ call dword kmain
4. GCC -m16 ใช้คำสั่ง 32 บิตบางส่วนใน Real Mode จึงต้องใช้ 386 ขึ้นไป โค้ด ข้อมูล และ Stack อยู่ร่วมกันภายใน 64 KiB ขนาด kernel.bin จำกัด 8192 ไบต์
5. kernel.c ตั้ง COM1 38400 8N1 แล้วตรวจบิต 5 และ 0 ของ Line Status Register เพื่อส่งและรับข้อมูลผ่าน Terminal

ลองเปลี่ยนข้อความใน kmain แล้วรัน make run อีกครั้ง ใช้ make clean เพื่อสร้างใหม่ทั้งหมด
หากเงียบ ให้ลอง make screen บน QEMU ที่รองรับ curses ตัว E บนจอ BIOS หมายถึงอ่านดิสก์ไม่ได้ โหมดนี้ส่งข้อความ COM1 ลง build/com1.log และไม่มี Serial Input
