---
title: "Assembly 16-Bit Tutorial"
format:
  revealjs:
    theme: dark
    highlight-style: monokai
    auto-animate-duration: 0.8
    code-line-numbers: true
    slide-number: true
    auto-stretch: false
---

### CPU Archictecture

![](cpu_architecture.png)

- CPU Lifecycle
  1. Fetch อ่านคำสั่งจาก Memory
  2. Decode ถอดรหัสคำสั่ง
  3. Execute ประมวลผลคำสั่ง

---

### What is Register?

- A register is a small, very fast storage cell inside the processor.
- 8086 registers are 16 bits wide; four of them can also be split into two 8-bit halves.
- The 8086 has 14 registers: 
  - 4 general-purpose data registers, 
  - 4 pointer/index registers, 
  - 4 segment registers, the instruction pointer (IP) 
  - and the FLAGS register.

---

### The 8086 Register Set

![](8086_registers.png)

---

## Registers

---

### General-Purpose Registers

:::{.notes}
examples/ex1.asm
:::

```asm
mov ax, 10         ; base 10
mov bx, 0x0A       ; base 16
mov cx, 0b00001010 ; base 2
mov dx, 0Ah        ; base 16

nop
```


| Register | Hexadecimal | Decimal |
|---|---|---:|
| AX | 000A | 10 |
| BX | 000A | 10 |
| CX | 000A | 10 |
| DX | 000A | 10 |

---

### High and Low Registers


:::{.notes}
examples/ex2.asm
:::

```asm
mov ax, 0x1234
mov ah, 0xAB
mov al, 0xCD

mov bx, 0x5678
mov bh, 0xEF
mov bl, 0x01

nop
```

---

### High and Low Registers (cont.)

| Instruction | AX | AH | AL | BX | BH | BL |
|---|---|---|---|---|---|---|
| `mov ax, 0x1234` | 1234 | 12 | 34 | 0000 | 00 | 00 |
| `mov ah, 0xAB` | AB34 | AB | 34 | 0000 | 00 | 00 |
| `mov al, 0xCD` | ABCD | AB | CD | 0000 | 00 | 00 |
| `mov bx, 0x5678` | ABCD | AB | CD | 5678 | 56 | 78 |
| `mov bh, 0xEF` | ABCD | AB | CD | EF78 | EF | 78 |
| `mov bl, 0x01` | ABCD | AB | CD | EF01 | EF | 01 |

---

### Copy Register to Register

:::{.notes}
examples/ex3.asm
:::

```asm
mov ax, 0x1234

mov bx, ax
mov cx, bx
mov dx, cx

mov ax, 0xFFFF

```

---

### Copy Register to Register (cont.)

| Instruction | AX | AH | AL | BX | BH | BL |
|---|---|---|---|---|---|---|
| `mov ax, 0x1234` | 1234 | 12 | 34 | 0000 | 00 | 00 |
| `mov ah, 0xAB` | AB34 | AB | 34 | 0000 | 00 | 00 |
| `mov al, 0xCD` | ABCD | AB | CD | 0000 | 00 | 00 |
| `mov bx, 0x5678` | ABCD | AB | CD | 5678 | 56 | 78 |
| `mov bh, 0xEF` | ABCD | AB | CD | EF78 | EF | 78 |
| `mov bl, 0x01` | ABCD | AB | CD | EF01 | EF | 01 |

---

### Moving Between High and Low Registers

:::{.notes}
examples/ex4.asm
:::

```asm
mov ax, 0x1234
mov bx, 0xABCD

mov ch, al
mov cl, ah

mov dh, bl
mov dl, bh

nop
```

---

### Operand Size

:::{.notes}
examples/ex5.asm
:::

```asm

mov ax, 0x1234
mov bx, ax

mov al, 0xAB
mov bl, al

; mov ax, bl    ; Invalid
; mov al, bx    ; Invalid
; mov ah, cx    ; Invalid

nop
```

---

### Operand Size (cont.)

| Instruction | Source | Destination | Valid |
|---|---:|---:|:---:|
| `mov ax, bx` | 16 bits | 16 bits | ✅ |
| `mov al, bl` | 8 bits | 8 bits | ✅ |
| `mov ah, bl` | 8 bits | 8 bits | ✅ |
| `mov ax, bl` | 8 bits | 16 bits | ❌ |
| `mov al, bx` | 16 bits | 8 bits | ❌ |


:::{.notes}

```asm
mov bl, 0xAB

mov ax, 0 ; expand size to 0000 (16 bits)
mov al, bl

nop
```
:::

---

### 8-bit vs. 16-bit Operations

:::{.notes}
examples/ex6.asm
:::

```asm
mov ax, 0x12FF

add al, 1

mov bx, 0x12FF

add bx, 1

nop
```

---

### 8-bit vs. 16-bit Operations (cont.)

- Carry Flag (CF) ทำหน้าที่เก็บ บิตที่ทดเกินออกมาจากหลักซ้ายสุด (Most Significant Bit - MSB) ของขนาดตัวดำเนินการ (Operand) ที่กำลังคำนวณอยู่

| Instruction | AX | BX | CF |
|---|---|---|---|
| `mov ax, 0x12FF` | 12FF | 0000 | 0 |
| `add al, 1` | **1200** | 0000 | 1 |
| `mov bx, 0x12FF` | 1200 | 12FF | 1 |
| `add bx, 1` | 1200 | **1300** | 0 |

---

## Arithmetic

---

### Addition and Subtraction

:::{.notes}
examples/ex7.asm
:::

```asm
mov ax, 10
mov bx, 5

add ax, bx
sub ax, 3

mov cx, ax
add cx, bx

nop
```

---

### Addition and Subtraction (cont.)

| Instruction | AX | BX | CX |
|---|---|---|---|
| `mov ax, 10` | 000A | 0000 | 0000 |
| `mov bx, 5` | 000A | 0005 | 0000 |
| `add ax, bx` | 000F | 0005 | 0000 |
| `sub ax, 3` | 000C | 0005 | 0000 |
| `mov cx, ax` | 000C | 0005 | 000C |
| `add cx, bx` | 000C | 0005 | 0011 |

---

### Increment and Decrement

:::{.notes}
examples/ex8.asm

```asm
inc ax
add ax, 1 ; ผลลัพธ์ใน AX เหมือนกัน แต่ INC จะไม่เปลี่ยน Carry Flag (CF) ขณะที่ ADD จะปรับค่า CF ตามผลลัพธ์
```
:::

```asm
mov ax, 5
mov bx, 10

inc ax
inc ax

dec bx
dec bx

add ax, bx

nop
```

---

### Increment and Decrement (cont.)

| Instruction | AX (Decimal) | BX (Decimal) |
|---|---:|---:|
| `mov ax, 5` | 5 | 0 |
| `mov bx, 10` | 5 | 10 |
| `inc ax` | 6 | 10 |
| `inc ax` | 7 | 10 |
| `dec bx` | 7 | 9 |
| `dec bx` | 7 | 8 |
| `add ax, bx` | 15 | 8 |

---

### FLAGS Register

| Flag | เงื่อนไขที่ทำให้เป็น 1 | Name |
|---|---|--|
| **ZF** | ผลลัพธ์เป็นศูนย์ | Zero Flag |
| **SF** | Most Significant Bit ของผลลัพธ์เป็น 1 | Sign Flag |
| **CF** | เกิด Carry จากการบวก หรือ Borrow จากการลบ | Carry Flag (Unsigned Overflow) |
| **OF** | ผลลัพธ์แบบ Signed เกินช่วงที่จัดเก็บได้ | Overflow Flag (Signed Overflow) |

::: {.notes}

- เพิ่ม Watch ใน VS Code

| Register / Flag | Watch Expression |
|---|---|
| AX | `$eax & 0xffff` |
| AL | `$eax & 0xff` |
| FLAGS | `$eflags & 0xffff` |
| CF | `($eflags >> 0) & 1` |
| ZF | `($eflags >> 6) & 1` |
| SF | `($eflags >> 7) & 1` |
| OF | `($eflags >> 11) & 1` |

:::

---

### Zero Flag (ZF)

:::{.notes}
examples/ex9.asm
:::

```asm
mov ax, 5
mov bx, 5

sub ax, bx

inc ax

dec ax

nop
```

---

### Zero Flag (ZF) (cont.)

| Instruction | AX | ZF |
|---|---|---:|
| `mov ax, 5` | 0005 | ไม่เปลี่ยน |
| `mov bx, 5` | 0005 | ไม่เปลี่ยน |
| `sub ax, bx` | 0000 | 1 |
| `inc ax` | 0001 | 0 |
| `dec ax` | 0000 | 1 |

:::{.notes}

- ถ้า AX มีค่าเป็นศูนย์ ZF จะต้องเป็น 1 เสมอหรือไม่?

```asm
mov ax, 5 ; ไม่ทำให้ ZF เปลี่ยน
add ax, 1 ; ทำให้ ZF เปลี่ยน

mov ax, 0

nop
```

:::

---

### Sign Flag (SF)

:::{.notes}
examples/ex10.asm
:::

```asm
mov al, 5
mov bl, 8

sub al, bl

nop

```

- จะได้ -3 ที่เก็บในรูป Two's Complment
```
11111101
```

---

### Sign Flag (SF) (cont.)

| Representation | Value |
|---|---|
| Binary | 11111101 |
| Hexadecimal | FD |
| Unsigned Decimal | 253 |
| Signed Decimal | -3 |

- Flags

| AL | SF | ZF | CF | OF |
|---|---:|---:|---:|---:|
| FD | 1 | 0 | 1 | 0 |

---

### Carry Flag (CF)

:::{.notes}
examples/ex11.asm
:::


```asm
mov al, 255

add al, 1

nop
```

- Output

| CF | AL |
|---:|---|
| 1 | 00 |

---

### Carry Flag (CF) (cont.)

- เนื่องจาก AL มีขนาด 8 bits จึงรองรับ Unsigned Integer ได้ตั้งแต่ 0–255

$$
\begin{aligned}
255+1 &= 256 \\
11111111_2+1_2 &= 100000000_2
\end{aligned}
$$

---

### Carry Flag (CF) (cont.)

- ในกรณีที่ลบกันแล้วติดลบ ก็จะมี Borrow ทำให้จะมีการเก็บ Carry = 1 ด้วย



```asm
mov al, 0

sub al, 1

nop

```

- Output

| CF | AL |
|---:|---|
| 1 | FF |

---

### Carry Flag (CF) (cont.)

$$
\begin{aligned}
0 - 1 &= 0 + (-1) \\
00000000_2 + 11111111_2 &= 11111111_2  
\end{aligned}
$$

---

### Overflow Flag (OF)

- OF = 1 ก็ต่อเมื่อ "ตัวตั้งและตัวบวกมีเครื่องหมายเหมือนกัน (บิตซ้ายสุดเหมือนกัน) แต่ผลลัพธ์ที่ได้กลับมีเครื่องหมายตรงข้าม"

:::{.notes}
examples/ex12.asm
:::

```asm

mov al, 127

add al, 1

nop

```

$$
\begin{aligned}
01111111_2 + 00000001_2 = 10000000_2 \quad (-128_{10})
\end{aligned}
$$

| AL | CF | ZF | SF | OF |
|---|---:|---:|---:|---:|
| 80 | 0 | 0 | 1 | 1 |

---

### NEG Instruction

- เป็นการทำ Two's complement

$$
\begin{aligned}
\text{destination} = 0 - \text{destination}
\end{aligned}
$$

---

### NEG Instruction (cont.)

- ตัวอย่าง: สมมติให้ AL (8 บิต) มีค่าเป็น 5 (0000 0101)

1. กลับบิตทั้งหมด (NOT): 1111 1010

2. บวก 1: 1111 1011 (ซึ่งมีค่าเท่ากับ -5 ในระบบ Signed 8-bit หรือ FBh ในฐานสิบหก)

---

### NEG Instruction (cont.)

:::{.notes}
examples/ex13.asm
:::

```asm
mov al, 5

neg al

neg al

nop
```

- OUTPUT

| Instruction | Binary | Hex | Signed Decimal |
|---|---|---|---:|
| `mov al, 5` | 00000101 | 05 | 5 |
| `neg al` | 11111011 | FB | -5 |
| `neg al` | 00000101 | 05 | 5 |

---

### CMP Instruction

:::{.notes}
examples/ex14.asm
:::

- CMP ทำงานคล้าย SUB แต่เก็บเฉพาะผลกระทบต่อ FLAGS

```asm
mov ax, 10
mov bx, 10

cmp ax, bx

mov bx, 5
cmp ax, bx

mov bx, 20
cmp ax, bx

nop
```

---

### CMP Instruction (cont.)

| Comparison | AX | BX | ZF | SF | CF |
|---|---:|---:|---:|---:|---:|
| `10 - 10` | 10 | 10 | 1 | 0 | 0 |
| `10 - 5` | 10 | 5 | 0 | 0 | 0 |
| `10 - 20` | 10 | 20 | 0 | 1 | 1 |

---

## Memory Addressing

---

### 1. Addressing Modes

- Addressing Mode คือวิธีการระบุตำแหน่งของ Operand ที่ Instruction ต้องการใช้งาน

| Addressing Mode | Example | Description |
|---|---|---|
| Immediate | `mov ax, 5` | ค่าคงที่ |
| Register | `mov ax, bx` | ข้อมูลใน Register |
| Direct Memory | `mov ax, [0x1000]` | ข้อมูลใน Memory ที่ระบุ Offset โดยตรง |
| Register Indirect | `mov ax, [bx]` | ใช้ Register เก็บ Offset |

---

### 1. Addressing Modes (cont.)

| Addressing Mode | Example | Description |
|---|---|---|
| Base + Displacement | `mov ax, [bx+2]` | Offset จาก Register บวกค่าคงที่ |
| Base + Index | `mov ax, [bx+si]` | Offset จากผลรวมของ Register |
| Base + Index + Displacement | `mov ax, [bx+si+2]` | ผลรวมของ Register และค่าคงที่ |


---

### Example 1 — Register vs Memory

:::{.notes}
examples/ex15.asm

- เทียบกับ C

```c
uint16_t x = 0x1234;

uint16_t *p = &x;

uint16_t *a = p;
uint16_t c = *p;
```

| Assembly | C เชิงแนวคิด |
|---|---|
| `BX` | `p` |
| `[BX]` | `*p` |
| `mov ax, bx` | `a = p;` |
| `mov cx, [bx]` | `c = *p;` |

:::

```asm

mov bx, 0x1000

mov word [bx], 0x1234

mov ax, bx
mov cx, [bx]

nop
```

| Register | Value | Description |
|---|---|---|
| AX | `1000` | ค่าใน BX |
| BX | `1000` | Offset |
| CX | `1234` | ข้อมูลใน Memory |

---

### Example 1 — Register vs Memory (cont.)

- BX ใน Real Mode เก็บเพียง Offset และทำงานร่วมกับ DS เพื่อเข้าถึงข้อมูลใน Memory

![](memory_offset.png)




---

### Example 2 - Direct Memory Addressing


:::{.notes}
examples/ex16.asm

- ใส่ลงใน Debugger Console (/3 คือ 3 block) ส่วน /3x คือแสดงเป็น hex 3 block

```
-exec x/3xh 0x1000
```

- แสดงเป็น unsigned integer

```
-exec x/3uh 0x1000
```

:::

```asm
mov word [0x1000], 10
mov word [0x1002], 20

mov ax, [0x1000]
mov bx, [0x1002]

add ax, bx

mov [0x1004], ax

nop
```

![](memory_offset2.png)

---

### Example 2 - Direct Memory Addressing (cont.)

![](memory_offset3.png)

| Address (Offset) | Word (Hex) | Decimal |
|---|---|---:|
| `0x1000` | 000A | 10 |
| `0x1002` | 0014 | 20 |
| `0x1004` | 001E | 30 |

---

### 2. Data Size

| Data Type | Size | Bits 
|---|---:|---:|
| BYTE | 1 Byte | 8 |
| WORD | 2 Bytes | 16 |
| DWORD | 4 Bytes | 32 |
| QWORD | 8 Bytes | 64 |

---

### Example 3 - BYTE vs. WORD

:::{.notes}
examples/ex17.asm
:::

```asm
mov byte [0x1000], 0x12
mov byte [0x1001], 0x34

mov al, [0x1000]
mov bl, [0x1001]

mov cx, [0x1000]

nop
```

![](memory_offset4.png)

---

### Example 3 - BYTE vs. WORD (cont.)

- Memory Layout

| Address | Data |
|---|---|
| `0x1000` | 12 |
| `0x1001` | 34 |

---

### Example 3 - BYTE vs. WORD (cont.)

- OUTPUT

| Register | Value |
|---|---|
| AL | `12` |
| BL | `34` |
| CX | `3412` |

![](register_cx.png)

---

### Little Endian

```asm
mov ax, 0x1234
mov [0x1000], ax
```

![](little_endian.excalidraw.png){width="60%" fig-align="center"}

---

### Little Endian (cont.)

:::{.notes}
examples/ex18.asm
:::

```asm
mov ax, 0x1234
mov bx, 0xABCD

mov [0x1000], ax
mov [0x1002], bx

mov cl, [0x1000]
mov ch, [0x1001]

mov dl, [0x1002]
mov dh, [0x1003]

nop
```

:::{.notes}

- ทำใน Debug Console

- ดูค่าใน memory (offset) แบบ byte ตำแหน่ง 0x1000

```txt
-exec x/4xb 0x1000
```

- OUTPUT

```txt
0x1000:  0x34  0x12  0xcd  0xab
```

- ดูค่าใน memory (offset) แบบ word ตำแหน่ง 0x1000

```txt
-exec x/2xh 0x1000
```

- OUTPUT

```txt
0x1000:  0x1234  0xabcd
```

- ดูค่าใน register (base 16)

```txt
-exec p/x $ch
```

- ดูค่าใน register (base 10)

```txt
-exec p/d $ch
```

- ดูค่าใน register (base 2)

```txt
-exec p/t $ch
```

:::

---

### 4. Register Indirect Addressing

#### Example 5 - Pointer Arithmetic

:::{.notes}
examples/ex19.asm
:::

```asm
mov bx, 0x1000

mov word [bx], 10

add bx, 2
mov word [bx], 20

add bx, 2
mov word [bx], 30
```

:::{.notes}

- ดูค่าใน memory 6 byte เริ่มที่ 0x1000

```txx
-exec x/6xb 0x1000
```

- ดูค่า register ax (base 16)

```txt
-exec p/x $ax
```

- ดูค่า register ax (base 10)

```txt
-exec p/d $ax
```

- ดูค่า register ax (base 2)

```txt
-exec p/t $ax
```

- เปรียบเทียบกับ C

```c
uint16_t a[3];

uint16_t *p = a;

*p = 10;

p++;
*p = 20;

p++;
*p = 30;
```

- สิ่งที่น่าสนใจคือ

```c
p++;
```

- เทียบเท่ากับ 

```asm
add bx, 2
```

:::

---

#### Example 5 - Pointer Arithmetic (cont.)

```asm
mov bx, 0x1000

mov ax, [bx]

add bx, 2
mov cx, [bx]

add bx, 2
mov dx, [bx]

nop
```

| Address | Value (Decimal) |
|---|---:|
| `0x1000` | 10 |
| `0x1002` | 20 |
| `0x1004` | 30 |

---

### 5. Base + Displacement Addressing

#### Example 6 - Accessing Array Elements

:::{.notes}
examples/ex20.asm
:::

```asm
mov bx, 0x1000

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30
mov word [bx+6], 40
mov word [bx+8], 50

mov ax, [bx]
mov cx, [bx+4]
mov dx, [bx+8]

nop
```

---

### Example 6 - Accessing Array Elements (cont.)

| C Expression | Assembly | Address | Value |
|---|---|---|---:|
| `a[0]` | `[bx]` | 1000 | 10 |
| `a[1]` | `[bx+2]` | 1002 | 20 |
| `a[2]` | `[bx+4]` | 1004 | 30 |
| `a[3]` | `[bx+6]` | 1006 | 40 |
| `a[4]` | `[bx+8]` | 1008 | 50 |

---

### Example 6 - Accessing Array Elements (cont.)

- หา Address Memory (offset)

$$
\begin{aligned}
Address(a[i])=BaseAddress+i\times ElementSize
\end{aligned}
$$

- ตัวอย่าง

$$
\begin{aligned}
Address(a[3])&=0x1000+3\times2 \\
&=\boxed{0x1006}
\end{aligned}
$$

---

### 6. Base + Index Addressing

#### Example 7 - BX and SI

:::{.notes}
examples/ex21.asm
:::

```asm
mov bx, 0x1000

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30

```

---

### Example 7 - BX and SI (cont.)

```asm
mov si, 0
mov ax, [bx+si]

add si, 2
mov cx, [bx+si]

add si, 2
mov dx, [bx+si]

nop
```

---

### Example 7 - BX and SI (cont.)

| BX | SI | Effective Address | Data |
|---|---|---|---:|
| 1000 | 0000 | 1000 | 10 |
| 1000 | 0002 | 1002 | 20 |
| 1000 | 0004 | 1004 | 30 |

- Effective Address (EA)
  - BX ทำหน้าที่เป็น Base และ SI ทำหน้าที่เป็น Index ในหน่วย Byte

$$
\begin{aligned}
EA=BX+SI
\end{aligned}
$$

---

### Example 7 - BX and SI (cont.)

- ข้อจำกัดของ 8086 Addressing Modes
ใน 16-bit Addressing เราไม่สามารถเลือก Register ใดก็ได้มาใช้ภายใน []

| Valid | Invalid |
|---|---|
| `[bx]` | `[ax]` |
| `[si]` | `[cx]` |
| `[di]` | `[dx]` |
| `[bp]` | `[sp]` |

---

### Example 7 - BX and SI (cont.)

| Valid | Invalid |
|---|---|
| `[bx+si]` | `[bx+bp]` |
| `[bx+di]` | `[si+di]` |
| `[bp+si]` | `[ax+bx]` |
| `[bp+di]` | `[bx+si*2]` |

---

### 7. Operand Size Specification

#### Example 8 - Why BYTE and WORD?

:::{.notes}

examples/ex22.asm

- เมื่อ Assemble จะพบ Error ประมาณนี้

```txt
error: operation size not specified
```
:::

```asm
mov bx, 0x1000

mov [bx], 5

nop
```

- อันนี้ไม่จำเป็น

```asm
mov [bx], al    ; 8 bits
mov [bx], ax    ; 16 bits

mov al, [bx]    ; 8 bits
mov ax, [bx]    ; 16 bits
```

---

### 8. Memory to Memory Transfer

#### Example 9 - Copying Data

- คำสั่ง MOV ทั่วไปของ x86 ไม่รองรับ Memory Operand ทั้งสองฝั่งพร้อมกันจึงต้องใช้ Register เป็นตัวกลาง

:::{.notes}
examples/ex23.asm

:::

```asm
mov word [0x1000], 0x1234

; Invalid instruction
; mov [0x2000], [0x1000]

mov ax, [0x1000]
mov [0x2000], ax

nop
```

---

#### Example 9 - Copying Data (cont.)

![](./copy_data.excalidraw.png){fig-align="center"}


---

### 9. Exercise

:::{.notes}
examples/ex24.asm
:::

```asm
mov bx, 0x1000

mov word [bx], 0x1234
mov word [bx+2], 0x5678

mov byte [bx+1], 0xAB

mov ax, [bx]
mov cx, [bx+1]
mov dx, [bx+2]

nop
```

---

### 9. Exercise (cont.)

1. จงแสดงข้อมูลใน Memory ตั้งแต่ 0x1000 ถึง 0x1003
2. AX, BX, CX และ DX มีค่าเท่าไร?
3. ทำไม CX จึงมีค่าต่างจาก AX และ DX?
4. หากเปลี่ยน mov byte [bx+1], 0xAB เป็น mov word [bx+1], 0xAB ผลลัพธ์จะเปลี่ยนแปลงอย่างไร?


:::{.notes}


| Instruction | 1000 | 1001 | 1002 | 1003 |
|---|---|---|---|---|
| Initial | ?? | ?? | ?? | ?? |
| `mov word [bx], 0x1234` | 34 | 12 | ?? | ?? |
| `mov word [bx+2], 0x5678` | 34 | 12 | 78 | 56 |
| `mov byte [bx+1], 0xAB` | 34 | AB | 78 | 56 |


| Register | Value |
|---|---|
| AX | AB34 |
| BX | 1000 |
| CX | 78AB |
| DX | 5678 |


| Debug Console | Description |
|---|---|
| `-exec x/8xb 0x1000` | อ่าน 8 Bytes ในฐาน 16 |
| `-exec x/4xh 0x1000` | อ่าน 4 Words ในฐาน 16 |
| `-exec x/4uh 0x1000` | อ่าน 4 Words แบบ Unsigned Decimal |
| `-exec x/4dh 0x1000` | อ่าน 4 Words แบบ Signed Decimal |
| `-exec x/8cb 0x1000` | อ่าน 8 Bytes แบบ Character |
:::

---

## Real Mode, Segmentation and Physical Addressing

---

### 1. Why Do We Need Segmentation?

- ตัว CPU ของ 8086 มีขนาดรีจิสเตอร์และรองรับการคำนวณภายในที่ 16-bit แต่มีระบบ Address Bus ขนาด 20-bit เพื่อให้อ้างอิง Memory ได้สูงสุด 1 MB

- การอ้างอิงที่อยู่จริง (Physical Address) จึงต้องนำค่า Segment Register มาเลื่อนบิตเพื่อเป็น Base Address แล้วนำไปบวกกับ Offset (Effective Address: EA)

---

### 1. Why Do We Need Segmentation? (cont.)

- Find physical address

$$
\begin{aligned}
Physical\ Address &= (DS\times16_{10})+EA \\
&=(0x2000\times16_{10})+0x1000 \\
&=\boxed{0x21000}
\end{aligned}
$$

---

### 1. Why Do We Need Segmentation? (cont.)

- จากตัวอย่างที่เรียนมาในบทก่อนๆ จะเห็นได้ว่ามีค่าเริ่มต้นที่ 0x0000 ซึ่งจะไปทับพื้นที่ของ IVT หรือ Interrupt Vector Table เพราะ IVT มีค่าระหว่าง 0x0000 ถึง 0x03FF

- ดังนั้นค่าโดยประมาณจะเริ่มให้ DS เป็น 0x1000 เพื่อให้ไม่ทับกับ IVT

---

### 2. Real Mode

- Real Mode หรือ Real Address Mode เป็นรูปแบบการทำงานของ CPU ในตระกูล x86 ที่สืบทอดรูปแบบการเข้าถึง Memory จาก Intel 8086

**คุณสมบัติที่สำคัญ**

- ใช้ Segment และ Offset ในการเข้าถึง Memory
- Segment Register มีขนาด 16 bits
- Offset ปกติมีขนาด 16 bits
- แต่ละ Segment มีขนาด 64 KiB ใน Real Mode ปกติ
- ไม่มี Memory Protection ระหว่างโปรแกรมแบบ Protected Mode
- สามารถเรียกใช้ Legacy BIOS Services ได้เมื่อมี BIOS เตรียมไว้

---

### 3. Segment and Offset

การอ้างถึงตำแหน่งใน Memory ประกอบด้วยข้อมูลสองส่วน

| Component | Description |
|---|---|
| Segment | ค่าที่ใช้คำนวณตำแหน่งเริ่มต้นของบริเวณ Memory |
| Segment Base | ตำแหน่งเริ่มต้นของบริเวณ Memory |
| Offset | ระยะห่างจาก Segment Base หน่วยเป็น Byte |
| Physical Address | ตำแหน่งจริงที่ต้องการเข้าถึง |

---

### 3. Segment and Offset (cont.)


- เขียน Logical Address ในรูปแบบ

```txt
Segment:Offset
```

- ตัวอย่าง

```txt
1000:0020
```

**Physical Address Calculation**

$$
\boxed{Physical\ Address=(Segment\times16)+Offset}
$$

หรือ

$$
\boxed{Physical\ Address=(Segment\ll4)+Offset}
$$

---

### Example 1 - Default Data Segment

```asm
xor ax, ax ; ax = 0x0000
mov ds, ax ; ds = 0x0000

mov bx, 0x1000

mov word [bx], 0x1234 ; mov word [dx:bx], 1234

mov ax, [bx]

nop ; physical address = 0x1000
```

---

### Example 2 - Changing Data Segement

:::{.notes}

examples/ex25.asm

:::

- ค่า Physical Address มีค่าเป็นเท่าไร ?

```asm
mov ax, 0x2000
mov ds, ax

mov bx, 0x1000

mov word [bx], 0x1234

mov cx, [bx]

nop
```

:::{.notes}

```
0x21000:	0x1234
```

:::

---

### 4. Segment Registers

- Intel 8086 มี Segment Registers หลัก 4 ตัว

| Register | Full Name | Purpose |
|---|---|---|
| CS | Code Segment | Instruction Fetch |
| DS | Data Segment | Data Access |
| SS | Stack Segment | Stack Operations |
| ES | Extra Segment | Additional Data Segment |

---

### 4. Segment Registers (cont.)

- Default Segment Registers

| Memory Access | Default Segment |
|---|---|
| Instruction Fetch | CS:IP |
| `[bx]` | DS:BX |
| `[si]` | DS:SI |
| `[di]` | DS:DI |
| `[bp]` | SS:BP |

---

### 4. Segment Registers (cont.)

- Default Segment Registers

| Memory Access | Default Segment |
|---|---|
| `[bx+si]` | DS:BX+SI |
| `[bp+di]` | SS:BP+DI |
| `PUSH`, `POP` | SS:SP |
| String Destination เช่น `MOVSB` | ES:DI |

---

### 4. Segment Registers (cont.)

- ข้อจำกัดของ Segment Registers

```asm
mov ds, 0x1000    ; Invalid
mov es, 0x2000    ; Invalid
mov ss, 0x3000    ; Invalid
```

คำสั่ง `MOV` ไม่สามารถนำ Immediate Value ไปเก็บใน Segment Register ได้โดยตรง

จึงใช้ General-Purpose Register เป็นตัวกลาง

```asm
mov ax, 0x1000
mov ds, ax

mov ax, 0x2000
mov es, ax
```

---

### 4. Segment Registers (cont.)

- ส่วน CS ไม่สามารถเปลี่ยนค่าด้วย MOV ได้

```asm
mov cs, ax        ; Invalid
```

- ต้องใช้คำสั่งที่เปลี่ยน Control Flow เช่น Far Jump หรือ Far Call

```asm
jmp 0x0000:start
```

- เพราะ CS จะผูกกับ IP และ CPU จะอาศัย CS:IP ในการหาคำสั่งถัดไป

$$
\text{Next Instruction Address} = (\text{CS} \times 16_{10}) + \text{IP}
$$

- หากอนุญาตให้ใช้ MOV เปลี่ยน CS อย่างเดียวโดยที่ IP ไม่เปลี่ยนพร้อมกัน จะทำให้ CPU กระโดดไปดึงคำสั่งถัดไปผิดตำแหน่งทันที

---

### Example 3 - DS vs. ES

:::{.notes}
examples/ex26.asm

- check memory

```txt
-exec x/1xh 0x10010
-exec x/1xh 0x20010
```

:::

```asm
mov ax, 0x1000
mov ds, ax

mov ax, 0x2000
mov es, ax

mov bx, 0x0010

mov word [ds:bx], 0xAAAA
mov word [es:bx], 0xBBBB

mov cx, [ds:bx]
mov dx, [es:bx]

nop
```

---

### Example 3 - DS vs. ES (cont.)

- Physical Address Calculation

| Segment | Offset | Physical Address | Data |
|---|---|---|---|
| DS = 1000 | 0010 | 10010 | AAAA |
| ES = 2000 | 0010 | 20010 | BBBB |

---

### Example 3 - DS vs. ES (cont.)

- ผลลัพธ์

| Register | Value |
|---|---|
| DS | 1000 |
| ES | 2000 |
| BX | 0010 |
| CX | AAAA |
| DX | BBBB |

---

### 5. Segment Override

- โดยปกติ CPU จะเลือกใช้ DS เป็นค่าเริ่มต้น 

```asm
mov ax, [bx]
```

- แต่เราสามารถระบุ Segment Register อื่นแทนได้ เรียกว่า Segment Override

```asm
mov ax, [ds:bx]
mov ax, [es:bx]
mov ax, [ss:bx]
mov ax, [cs:bx]
```

---

### Example 4 - Segment Override

```asm
mov ax, 0x1000
mov ds, ax

mov ax, 0x2000
mov es, ax

mov bx, 0x0100

mov word [bx], 100
mov word [es:bx], 200

mov ax, [bx]
mov cx, [ds:bx]
mov dx, [es:bx]

nop
```