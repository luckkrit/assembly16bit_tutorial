# Assembly 16-bit • Codespaces

แตก ZIP ที่รากโปรเจกต์ ให้เห็น Makefile และ .vscode ในโฟลเดอร์ที่ VS Code เปิดอยู่ ถ้ามีไฟล์ชื่อซ้ำให้รวมการตั้งค่าก่อน
ใช้ Dev Container เดิมได้ ตรวจด้วยคำสั่งต่อไปนี้

```bash
command -v nasm qemu-system-i386 gdb make ld objcopy
make check
```

ถ้าขาด ld หรือ objcopy ให้รัน sudo apt-get install -y binutils

1. เปิด main.asm เลือก Run and Debug → Assembly 16-bit (QEMU) แล้วกด F5 หรือคลิกปุ่มเขียว
2. จุดหยุดแรกคือ lesson ที่บรรทัด 1 ลูกศรแสดงคำสั่งที่กำลังจะทำ
3. เพิ่ม Watch ทีละรายการ
   - `$ds`
   - `$ebx & 0xffff`
   - `($ds << 4) + ($ebx & 0xffff)`
   - `$eax & 0xff`
4. กด F11 ทีละครั้ง หรือใช้ `-exec si` ใน Debug Console เพื่อเดินหนึ่งคำสั่ง เมื่อหยุดที่บรรทัด 4 ให้ทำนายตำแหน่งที่กำลังจะเขียน
5. หลังบรรทัด 4 ตรวจด้วย `-exec x/1xb 0x10020` ควรได้ 0x41 หลังบรรทัด 5 ค่า AL จะเท่ากับ 65 หรือ 0x41
6. หยุดที่ nop ด้วย Shift+F5 ก่อนถึง hlt ถ้า QEMU ค้างหลังปิด Debug ใช้ `make stop` ก่อนเริ่มใหม่

ถ้า GDB แสดง Disassembly เป็น 32 บิต ให้ยึด main.asm และผล ndisasm ใน make check สำหรับการอ่านคำสั่ง 16 บิต
ถ้า VS Code ยังไม่พบ ELF ให้รัน make แล้วเริ่มใหม่ หากต้องการทดสอบการเชื่อมต่อแยกให้ปิด Debug ก่อนแล้วรัน

```bash
make stop
make start
gdb -q build/lab.elf -ex 'target remote 127.0.0.1:1234' -ex 'thbreak *lesson' -ex continue
```

ใช้ si และ x/1xb 0x10020 ใน GDB ออกจาก GDB ด้วย quit แล้วรัน make stop
แก้เฉพาะ main.asm สำหรับแบบฝึกสั้น ๆ โค้ดรวมส่วนเริ่มต้นต้องไม่เกิน 510 ไบต์
