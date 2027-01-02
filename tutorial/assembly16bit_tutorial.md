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

mov word [bx], 0x1234 ; mov word [ds:bx], 1234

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

[หากอนุญาตให้ใช้ MOV เปลี่ยน CS อย่างเดียวโดยที่ IP ไม่เปลี่ยนพร้อมกัน จะทำให้ CPU กระโดดไปดึงคำสั่งถัดไปผิดตำแหน่งทันที]{style="font-size: 0.75em;"}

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

:::{.notes}
examples/ex27.asm
:::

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

---

### Example 4 - Segment Override (cont.)

- OUTPUT

| Instruction | Physical Address | Result |
|---|---|---|
| `mov ax, [bx]` | 10100 | AX = 100 |
| `mov cx, [ds:bx]` | 10100 | CX = 100 |
| `mov dx, [es:bx]` | 20100 | DX = 200 |

---

### 6. Overlapping Segments

- ใน Real Mode จุดเริ่มต้นของ Segment (แปลงเป็น Base Address) จะอยู่ห่างกัน 16 Bytes และแต่ละ segment จะมีขนาด 64 KiB

| Segment | Start Address | End Address |
|---|---|---|
| 1000 | 10000 | 1FFFF |
| 1001 | 10010 | 2000F |
| 1002 | 10020 | 2001F |
| 1003 | 10030 | 2002F |

---

### 6. Overlapping Segments (cont.)

| Segment | Start Address | 
|---|---|
| 1000 | 10000 |
| 1001 | 10010 |

---

### 6. Overlapping Segments (cont.)

- แต่ละ Segment ห่างกัน 
$$
\begin{aligned}
0x10010 - 0x10000 = 0x00010 = 16_{10}
\end{aligned}
$$

- แต่ละ Segment มีขนาด 
$$
\begin{aligned}
(0x1FFFF - 0x10000) + 1 &= 0x0FFFF + 1 \\
 &= 0x10000 \\
 &= 65,536_{10} / 1024_{10} \\ 
 &= 64\ \text{KiB}
\end{aligned}
$$

---

### 6. Overlapping Segments (cont.)

- Memory Layout

| Physical Address | Segment 1000 | Segment 1001 | Segment 1002 |
|---|:---:|:---:|:---:|
| 10000–1000F | 🟦 | | |
| 10010–1001F | 🟦 | 🟩 | |
| 10020–1FFFF | 🟦 | 🟩 | 🟧 |
| 20000–2000F | | 🟩 | 🟧 |
| 20010–2001F | | | 🟧 |

- [ดังนั้น Physical Address หนึ่งตำแหน่งสามารถอ้างถึงด้วย Logical Address ได้หลายค่า]{style="font-size:0.70em"}

---

### Example 5 - Overlapping Segments


:::{.notes}
examples/ex28.asm
:::

```asm
mov ax, 0x1000
mov ds, ax

mov ax, 0x1001
mov es, ax

mov bx, 0x0020
mov di, 0x0010

mov word [ds:bx], 0x1234

mov cx, [es:di]

mov word [es:di], 0xABCD

mov dx, [ds:bx]
nop

```

---

### Example 5 - Overlapping Segments (cont.)

- Address อันที่ 1

$$
\begin{aligned}
DS:BX&=1000:0020 \\
&=0x10000+0x0020 \\
&=\boxed{0x10020} 
\end{aligned}
$$

- Address อันที่ 2

$$
\begin{aligned}
ES:DI&=1001:0010 \\
&=0x10010+0x0010 \\
&=\boxed{0x10020}
\end{aligned}
$$

---

### Example 5 - Overlapping Segments (cont.)

:::{.notes}
- ทั้ง p และ q สามารถเข้าถึงข้อมูลตำแหน่งเดียวกันได้ เช่นเดียวกับ Logical Address สองค่าที่อ้างถึง Physical Address เดียวกันในตัวอย่างนี้

```c
uint16_t data;

uint16_t *p = &data;
uint16_t *q = &data;

*p = 0x1234;

uint16_t c = *q;

*q = 0xABCD;

uint16_t d = *p;
```


:::

| Instruction | CX | DX | Memory `0x10020` |
|---|---|---|---|
| `mov word [ds:bx], 0x1234` | 0000 | 0000 | 1234 |
| `mov cx, [es:di]` | 1234 | 0000 | 1234 |
| `mov word [es:di], 0xABCD` | 1234 | 0000 | ABCD |
| `mov dx, [ds:bx]` | 1234 | ABCD | ABCD |

---

### Example 6 - Multiple Logical Addresses

:::{.notes}
examples/ex29.asm

- หาค่า physical address ใน GDB

```
-exec p/x ($ds * 16) + $bx
-exec p/x ($ds * 16) + $si
-exec p/x ($ds * 16) + $di
```

:::

- What are these Physical Addresses?

```asm
mov ax, 0x1000
mov ds, ax
mov bx, 0x0100
mov word [bx], 0x5678

mov ax, 0x1010
mov ds, ax

mov si, 0x0000
mov cx, [si]

mov ax, 0x100F
mov ds, ax

mov di, 0x0010
mov dx, [di]
nop
```

---

### Example 6 - Multiple Logical Addresses (cont.)

| Segment | Offset | Segment Base | Physical Address |
|---|---|---|---|
| 1000 | 0100 | 10000 | 10100 |
| 1010 | 0000 | 10100 | 10100 |
| 100F | 0010 | 100F0 | 10100 |

- OUTPUT

```
CX = 5678
DX = 5678
```

---

### 7. Effective Address vs Physical Address

```asm
mov ax, [bx+si+2]
```

- Effective Address

$$
\begin{aligned}
EA=BX+SI+2
\end{aligned}
$$

- Physical Address

$$
\begin{aligned}
PA=(DS\times16)+EA
\end{aligned}
$$

---

### Example 7 — Effective Address Calculation

:::{.notes}
examples/ex30.asm

- Find physical address
- p/ คือ print command

```txt
-exec p/x ($ds * 16) + $bx + $si + 2
```

- Check Register cx and return as Hex, and Decimal

```txt
-exec info registers cx
```

:::

```asm
mov ax, 0x2000
mov ds, ax

mov bx, 0x0100
mov si, 0x0004

mov word [bx+si+2], 0x1234

lea cx, [bx+si+2]

mov dx, [bx+si+2]

nop
```

---

### Example 7 — Effective Address Calculation (cont.)

- Find EA

$$
\begin{aligned}
EA&=0x0100+0x0004+2 \\
&=\boxed{0x0106}
\end{aligned}
$$

- Find PA

$$
\begin{aligned}
PA&=0x20000+0x0106 \\
&=\boxed{0x20106}
\end{aligned}
$$

---

### Example 7 — Effective Address Calculation (cont.)

- Output

| Register | Value | Description |
|---|---|---|
| DS | 2000 | Segment |
| BX | 0100 | Base |
| SI | 0004 | Index |
| CX | 0106 | Effective Address |
| DX | 1234 | Data |

---

### Example 7 — Effective Address Calculation (cont.)

#### LEA - Load Effective Address

- LEA ไม่ได้ไปอ่านข้อมูลจาก Memory และไม่ได้นำ Segment Base มาบวกรวมด้วย (คำนวณแค่ Effective Address หรือ Offset เท่านั้น)

```asm
lea cx, [bx+si+2]
```

:::{.notes}
```c
p = &a[i];   // lea cx, [bx+si+2]
x = a[i];    // mov cx, [bx+si+2]
```
:::

---

### Example 8 — Instruction Fetch

:::{.notes}
examples/ex31.asm

- ตอน debug ใน vscode, ip จะต้องเปลี่ยนเป็น pc หรือ eip

```txt
$pc, x
```

- Bios โหลด Boot Loader มาเก็บที่ 0x7C00
- จะดูคำสั่งแต่ละคำสั่งเริ่มจาก 0x7C00 เป็นต้นมาจนถึง 0x7C1E จะรู้ว่าแต่ละคำสั่งมีกี่ bytes

```txt
-exec x/15i 0x7c00
```

- สามารถตรวจสอบ Address จริงด้วย

```bash
nm build/lab.elf | grep lesson
```

- และดู Machine Code ด้วย

```bash
ndisasm -b 16 -o 0x7C00 build/disk.img | head -n 25
```


:::

```asm
mov ax, 5
mov bx, 3

add ax, bx

inc ax

nop
```

---

### 9. Segmentation and Bootloader

- หากดูที่ไฟล์ `boot.asm`

```asm
entry:
    jmp 0x0000:start

start:
    cli

    xor ax, ax

    mov ss, ax
    mov sp, 0x7C00

    mov ds, ax
    mov es, ax
```

---

### 9. Segmentation and Bootloader (cont.)

- Legacy BIOS โหลด Boot Sector ไปยัง Physical Address `0x7C00`

| CS | IP | Segment Base | Physical Address |
|---|---|---|---|
| 0000 | 7C00 | 00000 | 07C00 |
| 07C0 | 0000 | 07C00 | 07C00 |
| 0700 | 0C00 | 07000 | 07C00 |
| 07B0 | 0100 | 07B00 | 07C00 |

---

### 9. Segmentation and Bootloader (cont.)

- การใช้ Far Jump เพื่อทำให้ CS มีค่าแน่นอนเป็นศูนย์ และให้ IP ตรงกับ Address ของ Label start ที่ Linker คำนวณไว้

```asm
jmp 0x0000:start
```

- จากนั้น

```asm
xor ax, ax

mov ds, ax
mov es, ax
```

- ทำให้ Segment Base ของ DS และ ES เป็นศูนย์


:::{.notes}

- Segment Registers

| Register | Expression |
|---|---|
| CS | `$cs` |
| DS | `$ds` |
| ES | `$es` |
| SS | `$ss` |
| IP | `$eip & 0xffff` |
| BX | `$ebx & 0xffff` |
| SI | `$esi & 0xffff` |
| DI | `$edi & 0xffff` |
| SP | `$esp & 0xffff` |

- Physical Address

| Register Pair | Expression |
|---|---|
| CS:IP | `($cs << 4) + ($eip & 0xffff)` |
| DS:BX | `($ds << 4) + ($ebx & 0xffff)` |
| DS:SI | `($ds << 4) + ($esi & 0xffff)` |
| ES:DI | `($es << 4) + ($edi & 0xffff)` |
| SS:SP | `($ss << 4) + ($esp & 0xffff)` |

- อ่านข้อมูลจาก DS:BX โดยตรง
- อ่าน 1 Byte

```c
*(unsigned char *)(($ds << 4) + ($ebx & 0xffff))
```

- อ่าน 1 Word

```c
*(unsigned short *)(($ds << 4) + ($ebx & 0xffff))
```

:::

---

## Stack, PUSH and POP

---

### 1. What Is a Stack?

- Stack เป็นโครงสร้างข้อมูลที่มีลักษณะการทำงานแบบ Last In, First Out (LIFO) ข้อมูลที่ถูกนำเข้าเป็นลำดับสุดท้ายจะถูกนำออกเป็นลำดับแรก

```c
#include <stdio.h>

int stack[100];
int top = -1;

void push(int value)
{
    stack[++top] = value;
}

int pop(void)
{
    return stack[top--];
}

```

---

### 1. What Is a Stack? (cont.)

```c
int main(void)
{
    push(10);
    push(20);
    push(30);

    printf("%d\n", pop());
    printf("%d\n", pop());
    printf("%d\n", pop());

    return 0;
}
```

- OUTPUT

```txt
30
20
10
```

---

### 1. What Is a Stack? (cont.)


| C Implementation | x86 Assembly |
|---|---|
| Array | Memory |
| `top` | SP |
| `push()` | PUSH |
| `pop()` | POP |

---

### 2. Stack Organization in 8086

- Stack ใน 8086 ใช้ Register หลักสองตัว

| Register | Full Name | Description |
|---|---|---|
| SS | Stack Segment | กำหนดฐานของ Stack Segment |
| SP | Stack Pointer | เก็บ Offset ของยอด Stack |

- และมี BP ที่มักใช้ช่วยเข้าถึงข้อมูลภายใน Stack

| Register | Full Name | Description |
|---|---|---|
| BP | Base Pointer | ใช้อ้างอิงข้อมูลภายใน Stack Frame |

---

### 2. Stack Organization in 8086 (cont.)

$$
\begin{aligned}
\boxed{Physical\ Address=(SS\times16)+SP}
\end{aligned}
$$

---

### Stack Initialization

- ดูจาก `boot.asm`

```asm
xor ax, ax

mov ss, ax
mov sp, 0x7C00
```

- OUTPUT

```
SS = 0x0000
SP = 0x7C00
```

$$
\begin{aligned}
Physical\ Address&=(0x0000\times16)+0x7C00 \\
&=\boxed{0x7C00}
\end{aligned}
$$

---

### Stack Growth Direction

- Stack ของ x86 เติบโตไปทาง Memory Address ที่ลดลง เรียกว่า Downward-growing Stack

| Physical Address | Memory Usage |
|---|---|
| `0x7C00` | Boot Code / Initial SP |
| `0x7BFE` | PUSH ครั้งที่ 1 |
| `0x7BFC` | PUSH ครั้งที่ 2 |
| `0x7BFA` | PUSH ครั้งที่ 3 |
| `0x7BF8` | PUSH ครั้งที่ 4 |
| ↓ | Stack เติบโตไปทาง Address ที่ต่ำลง |


---

### 3. PUSH Instruction

```asm
push source
```

**Operation for 16 bits**
- เมื่อ PUSH ข้อมูลขนาด 16 bits ลง Stack ค่า SP จะลดลง 2 ก่อนเขียนข้อมูลเสมอ

$$
\begin{aligned}
SP&=SP-2 \\
Memory[SS:SP]&=Source
\end{aligned}
$$

:::{.notes}

- Pseudocode

```c
SP = SP - 2;

address = (SS << 4) + SP;

write_word(address, source);
```

:::

---

### Example 1 - PUSH Instruction

:::{.notes}
examples/ex32.asm

- debug

```
-exec x/3xh 0x7bfa
```


:::

```asm
mov ax, 0x1234
mov bx, 0x5678
mov cx, 0xABCD
        ; SP = 0x7C00
push ax ; SP = 0x7BFE
push bx ; SP = 0x7BFC
push cx ; SP = 0x7BFA

nop     
```

| Instruction | AX | BX | CX | SP |
|---|---|---|---|---|
| Initial | 1234 | 5678 | ABCD | 7C00 |
| `push ax` | 1234 | 5678 | ABCD | 7BFE |
| `push bx` | 1234 | 5678 | ABCD | 7BFC |
| `push cx` | 1234 | 5678 | ABCD | 7BFA |

---

### 4. POP Instruction

```asm
pop destination
```

**Operation for 16 bits**
- เมื่อ PUSH ข้อมูลขนาด 16 bits ลง Stack ค่า SP จะเพิ่มขึ้น 2 ก่อนเขียนข้อมูลเสมอ

$$
\begin{aligned}
Destination&=Memory[SS:SP] \\
SP&=SP+2 
\end{aligned}
$$

:::{.notes}

- Pseudocode

```c
address = (SS << 4) + SP;

destination = read_word(address);

SP = SP + 2;
```
:::

---

### Example 2 - PUSH and POP

:::{.notes}
examples/ex33.asm
:::

```asm
mov ax, 0x1234
mov bx, 0x5678

push ax
push bx

pop cx
pop dx

nop
```

:::{.notes}
| Instruction | AX | BX | CX | DX | SP |
|---|---|---|---|---|---|
| Initial | 0000 | 0000 | 0000 | 0000 | 7C00 |
| `mov ax, 0x1234` | 1234 | 0000 | 0000 | 0000 | 7C00 |
| `mov bx, 0x5678` | 1234 | 5678 | 0000 | 0000 | 7C00 |
| `push ax` | 1234 | 5678 | 0000 | 0000 | 7BFE |
| `push bx` | 1234 | 5678 | 0000 | 0000 | 7BFC |
| `pop cx` | 1234 | 5678 | 5678 | 0000 | 7BFE |
| `pop dx` | 1234 | 5678 | 5678 | 1234 | 7C00 |


- ตรวจดูข้อมูลหลัง pop จะไม่มีข้อมูลโดนลบ เพราะ SP แค่เลื่อนตำแหน่ง 

```
-exec x/2xh 0x7bfc
```
:::

---

### Example 3 - Reusing Stack Memory

:::{.notes}
examples/ex34.asm


| Instruction | 7BFE | 7BFC | SP | DX |
|---|---|---|---|---|
| `push ax` | 1111 | ???? | 7BFE | 0000 |
| `push bx` | 1111 | 2222 | 7BFC | 0000 |
| `pop dx` | 1111 | 2222 | 7BFE | 2222 |
| `push cx` | 1111 | **3333** | 7BFC | 2222 |

:::

```asm
mov ax, 0x1111
mov bx, 0x2222
mov cx, 0x3333

push ax
push bx

pop dx     ; 0x2222

push cx    ; replace 0x2222 with 0x3333
           ; look at SP, the offset is the same address

nop
```

---

### 5. Application of Stack

#### Example 4 - Saving and Restoring Registers

:::{.notes}
examples/ex35.asm

| Instruction | AX | BX | CX | SP (Hex) |
|---|---:|---:|---:|---|
| Initial values | 100 | 200 | 0 | 7C00 |
| `push ax` | 100 | 200 | 0 | 7BFE |
| `push bx` | 100 | 200 | 0 | 7BFC |
| `mov ax, 5` | 5 | 200 | 0 | 7BFC |
| `mov bx, 10` | 5 | 10 | 0 | 7BFC |
| `add ax, bx` | 15 | 10 | 0 | 7BFC |
| `mov cx, ax` | 15 | 10 | 15 | 7BFC |
| `pop bx` | 15 | 200 | 15 | 7BFE |
| `pop ax` | 100 | 200 | 15 | 7C00 |

:::

::::{.columns}

:::{.column}
```asm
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
```
:::


:::{.column}
- OUTPUT

```
AX = 100
BX = 200
CX = 15
```
:::
::::

---

### Example 5 - Swapping Registers

:::{.notes}
examples/ex36.asm
:::

::::{.columns}
:::{.column}
```asm
mov ax, 10
mov bx, 20

push ax
push bx

pop ax
pop bx

nop
```
:::

:::{.column}
```c
int a = 10;
int b = 20;

int temp = a;
a = b;
b = temp;
```
:::
::::

| Register | Before | After |
|---|---:|---:|
| AX | 10 | 20 |
| BX | 20 | 10 |
| SP | 7C00 | 7C00 |

---

### XCHG - Swap Registers

:::{.notes}
examples/ex37.asm
:::

```asm
mov ax, 10
mov bx, 20

xchg ax, bx

mov bx, 0x1000
mov word [bx], 10
mov word [bx+2], 20
; xchg [bx], [bx+2] ; not allow


nop
```

---

### 6. PUSH and POP with Memory

:::{.notes}
examples/ex38.asm
:::

```asm
mov word [0x1000], 0x1234
mov word [0x1002], 0x5678

push word [0x1000]
push word [0x1002]

pop word [0x2000]
pop word [0x2002]

nop
```

| Address | Before Value | After Value
|---|---|---|
| 1000 | 1234 | 1234 |
| 1002 | 5678 | 5678 |
| 2000 | ???? | 5678 |
| 2002 | ???? | 1234 |


---

### Valid and Invalid Operands

- Register, Segment Register, word [bx] ใช้ได้

| Instruction | Valid |
|---|:---:|
| `push ax` | ✅ |
| `push bx` | ✅ |
| `push ds` | ✅ |
| `push word [bx]` | ✅ |
| `pop ax` | ✅ |
| `pop ds` | ✅ |
| `pop word [bx]` | ✅ |
---

### Valid and Invalid Operands

| Instruction | Valid |
|---|:---:|
| `push al` | ❌ |
| `pop ah` | ❌ |
| `push byte [bx]` | ❌ |
| `push 10` | ❌ บน 8086 ดั้งเดิม (CPU ปัจจุบันได้) |

---

### Example 7 - PUSHF and POPF

:::{.notes}
examples/ex38.asm

| Instruction | AL | CF | ZF | SP |
|---|---|---:|---:|---|
| `add al, 1` ครั้งแรก | 00 | 1 | 1 | 7C00 |
| `pushf` | 00 | 1 | 1 | 7BFE |
| `mov al, 5` | 05 | 1 | 1 | 7BFE |
| `add al, 1` ครั้งที่สอง | 06 | 0 | 0 | 7BFE |
| `popf` | 06 | 1 | 1 | 7C00 |
:::

```asm
mov al, 0xFF
add al, 1

pushf

mov al, 5
add al, 1

popf

nop
```

---

### 8. Accessing Stack Data Using BP

- เราไม่ใสามารถใช้ sp ในการอ้างอิง Address ได้

```asm
mov ax, [sp]     ; Invalid
```

- แต่สามารถใช้ BP เป็นตัวกลางได้ เพราะ BP ใช้ SS เป็น Default Segment

```asm
mov bp, sp
mov ax, [bp]  ; [ss:bp]
```

---

### Example 8 - Base Pointer

:::{.notes}
examples/ex40.asm
:::

::::{.columns}

:::{.column}

```asm
mov ax, 10
mov bx, 20
mov cx, 30

push ax
push bx
push cx

mov bp, sp

mov ax, [bp]
mov bx, [bp+2]
mov cx, [bp+4]

nop
```
:::
:::{.column}
| Register | Value |
|---|---:|
| AX | 30 |
| BX | 20 |
| CX | 10 |
| BP | 0x7BFA |
| SP | 0x7BFA |
:::
::::

---

### เปรียบเทียบ POP กับ MOV

- เมื่อ BP และ SP อ้างถึงตำแหน่งเดียวกันก่อน Execute

```asm
pop ax    

mov ax, [bp]
```

| Operation | อ่านข้อมูล | เปลี่ยน SP |
|---|:---:|:---:|
| `pop ax` | ✅ | ✅ |
| `mov ax, [bp]` | ✅ | ❌ |

- หากต้องการคืนค่า Address เดิม เช่น push มา 6 bytes  

```asm
add sp, 6
```

---

### 9. Stack Errors

#### 9.1 Unbalanced PUSH and POP

- หลังจาก Execute โปรแกรม SP ยังไม่กลับไปยังตำแหน่งเริ่มต้น ใน Procedure หากมีข้อมูลค้างอยู่บน Stack ขณะ Execute RET อาจทำให้ CPU นำข้อมูลผิดค่ามาใช้เป็น Return Address

:::{.notes}
examples/ex41.asm

:::

::::{.columns}
:::{.column}

```asm
mov ax, 10
mov bx, 20

push ax
push bx

pop cx
; pop dx

nop
```
:::
:::{.column}

| Instruction | SP |
|---|---|
| Initial | 7C00 |
| `push ax` | 7BFE |
| `push bx` | 7BFC |
| `pop cx` | 7BFE |

:::
::::

---

### 9.2 Stack Underflow


:::{.notes}

examples/ex42.asm

| Instruction | BX | CX | SP |
|---|---|---|---|
| Initial | 0000 | 0000 | 7C00 |
| `push ax` | 0000 | 0000 | 7BFE |
| `pop bx` | 1234 | 0000 | 7C00 |
| `pop cx` | 1234 | ???? | 7C02 |
:::

```asm
mov ax, 0x1234

push ax

pop bx
pop cx

nop
```

---

### 9.3 Stack Overflow

- Stack Overflow เกิดขึ้นเมื่อโปรแกรมใช้พื้นที่ Stack เกินขอบเขตที่จัดเตรียมไว้

**ตัวอย่างปัญหาที่พบได้**

- Recursive Function ที่ไม่มี Base Case
- การ PUSH ข้อมูลจำนวนมากโดยไม่คืนพื้นที่
- การจัดสรร Local Variables ขนาดใหญ่เกินไป

---

### 9.3 Stack Overflow (cont.)


- การกำหนดตำแหน่ง Stack ไม่เหมาะสม
- ใน Real Mode การเติบโตของ Stack อาจเขียนทับข้อมูลบริเวณอื่นได้ โดยไม่มีการตรวจสอบขอบเขตตามที่โปรแกรมเมอร์ตั้งใจไว้โดยอัตโนมัติ

---

## Control Flow and Conditional Jump

---

### 1. Sequential Execution

:::{.notes}
examples/ex43.asm

- ดูคำสั่ง ย้อนหลัง เริ่มจาก address 0x7c00 แต่ในความเป็นจริงดู $pc (IP)

```
-exec set disassembly-flavor intel
-exec set architecture i8086
-exec x/15i 0x7c00
```

- ดูผ่าน ndisasm ว่า machine code คือ asm อะไร

```
printf '\xe9\xfd\xff' | ndisasm -b 16 -
```

:::

::::{.columns}

:::{.column width="25%"}

- ให้ Address 0x7C18 และ CS เท่ากับศูนย์

```asm
mov ax, 5
mov bx, 10

add ax, bx
sub ax, 3

mov cx, ax

nop
```
:::

:::{.column}


| IP | Machine Code | Instruction | Size (Bytes) |
|---|---|---|---:|
| 7C18 | B8 05 00 | `mov ax, 5` | 3 |
| 7C1B | BB 0A 00 | `mov bx, 10` | 3 |
| 7C1E | 01 D8 | `add ax, bx` | 2 |
| 7C20 | 83 E8 03 | `sub ax, 3` | 3 |
| 7C23 | 89 C1 | `mov cx, ax` | 2 |
| 7C25 | 90 | `nop` | 1 |
:::
::::

---

### 2. Unconditional Jump

- คำสั่ง JMP ใช้สำหรับเปลี่ยนเส้นทางการทำงานของโปรแกรมโดยไม่มีเงื่อนไข

```asm
jmp label
```

- Label เป็นชื่อที่ใช้แทนตำแหน่งของคำสั่งหรือข้อมูลภายในโปรแกรม โดย Assembler และ Linker จะช่วยคำนวณตำแหน่งที่เกี่ยวข้อง

---

### Example 2 — JMP Instruction

::::{.notes}
examples/ex44.asm
::::

::::{.columns}

:::{.column}
```asm
mov ax, 5
mov bx, 10

jmp skip

add ax, bx
sub ax, 3

skip:
    mov cx, ax

nop
```
:::

:::{.column}
```c
int a = 5;
int b = 10;
int c;

goto skip;

a = a + b;
a = a - 3;

skip:
    c = a;
```
:::

::::

- JMP เปลี่ยนเส้นทางการทำงานผ่าน Instruction Pointer
- Label ไม่ใช่ Instruction
- JMP ไม่เปลี่ยน Arithmetic FLAGS
- คำสั่งที่อยู่ถัดจาก JMP อาจไม่ได้รับการ Execute

---

### 3. Types of Jump

- ใน Real Mode เราสามารถแบ่ง JMP โดยพิจารณาขอบเขตของตำแหน่งปลายทางได้ดังนี้

| Type | Register ที่เกี่ยวข้อง | Description |
|---|---|---|
| Short Jump | IP | กระโดดด้วย Relative Offset ขนาด 8 bits |
| Near Jump | IP | กระโดดภายใน Code Segment เดิม |
| Far Jump | CS และ IP | สามารถเปลี่ยน Code Segment ได้ |

---

### Short Jump

```asm
jmp short target
```

- มีช่วง Relative Displacement ตั้งแต่
$$
\begin{aligned}
-128\text{ ถึง }+127\ Bytes
\end{aligned}
$$

- โดยนับจาก Address ของคำสั่งถัดจาก JMP

---

### Near Jump

```asm
jmp near target
```

- ในตัวอย่าง 16-bit ปกติจะใช้ Relative Displacement ขนาด 16 bits โดย CS ยังคงเดิม

---

### Far Jump

```asm
jmp 0x0000:start
```

- ตัวอย่าง `boot.asm`

```asm
entry:
    jmp 0x0000:start

start:
    cli
```

- เมื่อ Execute Far Jump นี้ CPU จะกำหนด

```
CS = 0x0000
IP = Address of start
```

---

### Far Jump (cont.)

- หาก Label `start` อยู่ที่ 0x7C05


$$
\begin{aligned}
Physical\ Address=(0x0000\times16)+0x7C05 \\
=\boxed{0x7C05}
\end{aligned}
$$

- นี่คือเหตุผลที่ Bootloader ของเราเริ่มต้นด้วย Far Jump เพื่อกำหนดค่า CS ให้แน่นอน

---

### 4. Compare Instruction (CMP)

- ก่อนที่จะเลือกเส้นทางการทำงานตามเงื่อนไข CPU จำเป็นต้องมีข้อมูลสำหรับตัดสินใจ

```asm
cmp destination, source
```

- CPU คำนวณผลต่างภายใน จากนั้นปรับปรุง FLAGS โดยไม่เก็บผลลัพธ์กลับไปยัง Destination

$Result=Destination-Source$

---

### Example 3 - CMP Instruction

:::{.notes}

examples/ex45.asm

- ดู flags

```
-exec info registers eflags
```

:::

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

| Comparison | Internal Result | ZF | CF | SF | OF |
|---|---:|---:|---:|---:|---:|
| 10 − 10 | 0 | 1 | 0 | 0 | 0 |
| 10 − 5 | 5 | 0 | 0 | 0 | 0 |
| 10 − 20 | -10 | 0 | 1 | 1 | 0 |

---

### 5. Conditional Jump

- Conditional Jump เป็นคำสั่งที่ใช้ตรวจสอบสถานะของ FLAGS เพื่อพิจารณาว่าจะกระโดดไปยังตำแหน่งที่กำหนดหรือทำงานตามลำดับต่อไป

#### 5.1 Equality Comparison

| Instruction | Meaning | Condition |
|---|---|---|
| JE | Jump if Equal | ZF = 1 |
| JNE | Jump if Not Equal | ZF = 0 |
| JZ | Jump if Zero | ZF = 1 |
| JNZ | Jump if Not Zero | ZF = 0 |

---

### Example 4 - IF Statement

Why use `JNE` ?

:::{.notes}
examples/ex46.asm
:::

::::{.columns}

:::{.column}
```c
int a = 10;
int b = 10;
int result = 0;

if (a == b) {
    result = 1;
}
```
:::

:::{.column}


```asm
mov ax, 10
mov bx, 10
mov cx, 0

cmp ax, bx
jne done

mov cx, 1

done:
    nop
```
:::

::::

---

### 6. IF-Else Statement

#### Example 5 - IF-Else

:::{.notes}
examples/ex47.asm
:::

::::{.columns}

:::{.column}
```c
int a = 10;
int b = 20;
int result;

if (a == b) {
    result = 1;
} else {
    result = 0;
}
```
:::

:::{.column}

```asm
mov ax, 10
mov bx, 20

cmp ax, bx
jne else_block

mov cx, 1
jmp done

else_block:
    mov cx, 0

done:
    nop
```

:::
::::

---

### Exercise

- จากโค๊ดนี้ จะได้ `CX` มีค่าเป็นเท่าไร ?

:::{.notes}
examples/ex48.asm

แม้ AX และ BX จะเท่ากันก็ตาม

เนื่องจากหลังจาก Execute mov cx, 1 แล้ว CPU จะทำงานต่อไปยัง mov cx, 0 ตามลำดับ

Label ไม่มีความสามารถในการป้องกันการทำงานแบบ Fall-through
:::

```asm
mov ax, 10
mov bx, 10

cmp ax, bx
jne else_block

mov cx, 1

else_block:
    mov cx, 0

done:
    nop
```

---

### 7. Signed and Unsigned Comparison

#### Unsigned Comparison

| Instruction | Meaning | C Equivalent | FLAGS |
|---|---|---|---|
| JA | Above | `a > b` | CF = 0 และ ZF = 0 |
| JAE | Above or Equal | `a >= b` | CF = 0 |
| JB | Below | `a < b` | CF = 1 |
| JBE | Below or Equal | `a <= b` | CF = 1 หรือ ZF = 1 |

---

### 7. Signed and Unsigned Comparison

#### Signed Comparison

| Instruction | Meaning | C Equivalent | FLAGS |
|---|---|---|---|
| JG | Greater | `a > b` | ZF = 0 และ SF = OF |
| JGE | Greater or Equal | `a >= b` | SF = OF |
| JL | Less | `a < b` | SF ≠ OF |
| JLE | Less or Equal | `a <= b` | ZF = 1 หรือ SF ≠ OF |

---

### 7. Signed and Unsigned Comparison (cont.)

**เงื่อนไขในตารางนี้ใช้หลังจาก cmp a, b**

**เทคนิคการจำ**

- Above / Below สำหรับ Unsigned Integer
- Greater / Less สำหรับ Signed Integer
- Equal / Not Equal ใช้ได้ทั้งสองแบบ

---

### Example 6 - Signed vs. Unsigned

::::{.columns}

:::{.column}

```asm
mov al, 0xFF
mov bl, 0x01

mov cx, 0
mov dx, 0

cmp al, bl

ja unsigned_greater
jmp check_signed

unsigned_greater:
    mov cx, 1

```
:::

:::{.column}

```asm

check_signed:
    cmp al, bl

    jg signed_greater
    jmp done

signed_greater:
    mov dx, 1

done:
    nop
```
:::

::::


---

### Data Representation

:::{.notes}
examples/ex49.asm
:::

| Register | Binary | Unsigned | Signed |
|---|---|---:|---:|
| AL | 11111111 | 255 | -1 |
| BL | 00000001 | 1 | 1 |

::::{.columns}

:::{.column}

**Unsigned Comparison**

$$
\begin{aligned}
255>1=\text{True}
\end{aligned}
$$

```asm
ja unsigned_greater
```

:::

:::{.column}

**Signed Comparison**

$$
\begin{aligned}
-1>1=\text{False}
\end{aligned}
$$

```asm
jg signed_greater
```
:::
::::

| Register | Value |
|---|---|
| CX | 0001 |
| DX | 0000 |

---

### เปรียบเทียบกับภาษา C

::::{.columns}

:::{.column}
```c
uint8_t a = 0xFF;
uint8_t b = 0x01;

if (a > b)
    printf("Unsigned Greater\n");
```
:::

:::{.column}

```c
int8_t a = -1;
int8_t b = 1;

if (a > b)
    printf("Signed Greater\n");
```

:::

::::

---

### 8. Multiple Selection

#### Example 7 - Grade Calculation

:::{.notes}
examples/ex50.asm
:::

::::{.columns}

:::{.column}
```asm

mov ax, 75

cmp ax, 80
jae grade_a

cmp ax, 70
jae grade_b

cmp ax, 60
jae grade_c

cmp ax, 50
jae grade_d

mov bl, 'F'
jmp done
```
:::

:::{.column}

```asm
grade_a:
    mov bl, 'A'
    jmp done

grade_b:
    mov bl, 'B'
    jmp done

grade_c:
    mov bl, 'C'
    jmp done

grade_d:
    mov bl, 'D'

done:
    nop

```
:::
::::

---

#### Example 7 - Grade Calculation (cont.)


| AX (Decimal) | BL (Hex) | ASCII |
|---:|---|---|
| 85 | 41 | A |
| 75 | 42 | B |
| 65 | 43 | C |
| 55 | 44 | D |
| 45 | 46 | F |

---

### 9. Iteration and Loop

โครงสร้างการทำงานซ้ำสามารถสร้างได้จาก `Label`, `Conditional Jump` และ `Unconditional Jump`

#### Example 8 - While Loop


:::{.notes}

examples/ex51.asm

| Iteration | BX Before | AX Before | AX After | BX After |
|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 1 | 2 |
| 2 | 2 | 1 | 3 | 3 |
| 3 | 3 | 3 | 6 | 4 |
| 4 | 4 | 6 | 10 | 5 |
| 5 | 5 | 10 | 15 | 6 |
:::

::::{.columns}

:::{.column}

```c
int i = 1;
int sum = 0;

while (i <= 5) {
    sum += i;
    i++;
}
```

- OUTPUT

```
AX = 15
BX = 6
```
:::

:::{.column}

```asm
mov ax, 0
mov bx, 1

while_loop:

    cmp bx, 5
    jg done

    add ax, bx
    inc bx

    jmp while_loop

done:
    nop
```

:::

::::

---

### Example 9 - Do-While Loop

:::{.notes}
examples/ex52.asm
:::

::::{.columns}

:::{.column}
```c
int i = 1;
int sum = 0;

do {
    sum += i;
    i++;
} while (i <= 5);
```
:::

:::{.column}
```asm
mov ax, 0
mov bx, 1

do_loop:

    add ax, bx
    inc bx

    cmp bx, 5
    jle do_loop

nop
```
:::

::::

---

### 10. LOOP Instruction

- x86 มีคำสั่งสำหรับควบคุมการทำงานซ้ำโดยใช้ Count Register โดยเฉพาะ ใน Address Size แบบ 16-bit จะใช้ `CX`

- คำสั่ง LOOP ไม่เปลี่ยน FLAGS

**Syntax**

```asm
loop label
```

**Psuedocode**


```c
CX = (CX - 1) & 0xFFFF;

if (CX != 0)
    goto label;
```

---

### Example 10 — LOOP Instruction

:::{.notes}

examples/ex53.asm
examples/ex54.asm

| Iteration | CX Before | AX Before | AX After | CX After LOOP |
|---:|---:|---:|---:|---:|
| 1 | 5 | 0 | 5 | 4 |
| 2 | 4 | 5 | 9 | 3 |
| 3 | 3 | 9 | 12 | 2 |
| 4 | 2 | 12 | 14 | 1 |
| 5 | 1 | 14 | 15 | 0 |
:::

::::{.columns}

:::{.column}

```asm
mov ax, 0
mov cx, 5

repeat:

    add ax, cx

    loop repeat ; DEC cx 
                ; then check

nop
```
:::

:::{.column}
```asm
mov ax, 0
mov cx, 5

repeat:
    add ax, cx

    dec cx
    jnz repeat

nop
```
:::
::::

---

### Example 10 — LOOP Instruction (cont.)

| Property | LOOP | DEC + JNZ |
|---|---|---|
| จำนวน Instructions สำหรับควบคุมรอบ | 1 | 2 |
| Counter | CX | เลือก Register ได้ |
| เปลี่ยน FLAGS | ไม่เปลี่ยน | DEC เปลี่ยน Status Flags บางตัว |
| อาศัย ZF ในการตัดสินใจ | ไม่ | ใช่ |

---

### Example 11 - What happens when CX = 0 ?

:::{.notes}
examples/ex55.asm
:::

```asm
mov ax, 0
mov cx, 0

repeat:
    inc ax

    loop repeat

nop
```

---

### Example 11 - What happens when CX = 0 ? (cont.)

- แต่เมื่อ Execute คำสั่ง LOOP ครั้งแรก และ CX มีขนาด 16 bits

::::{.columns}

:::{.column}

- CX จะลบ 1 ก่อนค่อย check

$$
\begin{gathered}
0x0000-1=0xFFFF \\
\boxed{65,536\ iterations}
\end{gathered}
$$

:::

:::{.column}

| Iteration | CX Before | CX After |
|---:|---|---|
| 1 | 0000 | FFFF |
| 2 | FFFF | FFFE |
| 3 | FFFE | FFFD |
| ... | ... | ... |
| 65,535 | 0002 | 0001 |
| 65,536 | 0001 | 0000 |

:::
::::

---

### Example 11 - What happens when CX = 0 ? (cont.)

:::{.notes}
examples/ex56.asm
:::

- AX จะได้รับผลกระทบไปด้วย เลยวนกลับไปเป็น 0x0000
- ป้องกันได้โดยใช้ `jcxz` ซึ่งจะตรวจสอบค่า `cx` โดยไม่อาศัยค่า `ZF`
- `jcxz` เป็น short jump จะมีระยะกระโดดที่ -128 ถึง 127 (โดยดูขนาด bytes ของแต่ละคำสั่ง)

```asm
mov ax, 0
mov cx, 0

jcxz done

repeat:
    inc ax
    loop repeat

done:
    nop
```

---

### 11. Combining Loop and Memory Addressing

#### Example 12 - Array Summation

:::{.notes}
examples/ex57.asm

| Iteration | SI Before | CX Before | Memory Value | AX After |
|---:|---|---:|---:|---:|
| 1 | 0000 | 5 | 10 | 10 |
| 2 | 0002 | 4 | 20 | 30 |
| 3 | 0004 | 3 | 30 | 60 |
| 4 | 0006 | 2 | 40 | 100 |
| 5 | 0008 | 1 | 50 | 150 |


```
AX = 0x0096  (150)
BX = 0x0100
SI = 0x000A
CX = 0x0000
DS = 0x1000
```
:::

::::{.columns}

:::{.column}
```c
uint16_t a[] = {10,20,30,40,50};

uint16_t sum = 0;

for (int i = 0; i < 5; i++) {
    sum += a[i];
}
```

- เทียบกับ assembly

```asm
mov ax, 0x1000
mov ds, ax

mov bx, 0x0100

mov word [bx],   10
mov word [bx+2], 20
mov word [bx+4], 30
mov word [bx+6], 40
mov word [bx+8], 50
```
:::

:::{.column}
```asm

mov ax, 0
mov si, 0
mov cx, 5

sum_loop:

    add ax, [bx+si]

    add si, 2

    loop sum_loop

nop
```
:::

::::

---

### Example 13 - Infinite Loop

:::{.notes}
examples/ex58.asm
:::

```asm
mov ax, 0

forever:
    inc ax
    jmp forever
```

- NASM มีสัญลักษณ์ `$` ที่หมายถึงตำแหน่งเริ่มต้นของบรรทัด Assembly ปัจจุบันในที่นี้ จึงเป็นการกระโดดกลับมายังตำแหน่งเดิม (label ไม่ถือเป็นคำสั่ง แค่บอก Address)

```asm
jmp $
```

---

### JMP vs. HLT

- ดูจากไฟล์ `boot.asm`

```asm
finished:
    hlt
    jmp finished
```

| Property | `jmp $` | `hlt` |
|---|---|---|
| CPU Execute คำสั่งซ้ำตลอดเวลา | ใช่ | ไม่ |
| CPU เข้าสู่ Halt State | ไม่ | ใช่ |
| การใช้พลังงานโดยทั่วไป | สูงกว่า | ต่ำกว่า |
| ลักษณะการทำงาน | Busy Loop | รอเหตุการณ์ที่ปลุก CPU ได้ |

:::{.notes}

- สามารถใส่ string แล้ว comma, ได้

```txt
"CF", ($eflags >> 0) & 1
```

:::

---

## Procedures, CALL, RET and Stack Frame

---

### 1. What Is a Procedure?
Procedure คือกลุ่มของคำสั่งที่ถูกกำหนดขึ้นเพื่อทำงานบางอย่าง และสามารถถูกเรียกใช้งานจากส่วนต่าง ๆ ของโปรแกรมได้

---

### 2. Exploring the Limitations of JMP

#### Example 1 - Procedure using JMP

::::{.columns}

:::{.column}
```asm
mov ax, 5
mov bx, 10

jmp addition

continue_program:

    mov cx, ax
    jmp done

addition:

    add ax, bx
    jmp continue_program

done:
    nop
```
:::

:::{.column}

- OUTPUT

```txt
AX = 15
BX = 10
CX = 15
```

:::

::::

---

#### Example 1 - Procedure using JMP (cont.)

- เมื่อ addition ถูกเรียกครั้งที่สอง คำสั่ง จะยังคงกระโดดกลับไปยังตำแหน่งเดิม ทำให้เกิดการทำงานซ้ำไม่สิ้นสุด

- ปัญหาคือ JMP ไม่ได้บันทึกตำแหน่งที่จะกลับมาทำงานเอาไว้โดยอัตโนมัติ

::::{.columns}

:::{.column}
```asm
mov ax, 5
mov bx, 10

jmp addition

return_point1:

    mov cx, ax

    mov ax, 20
    mov bx, 30

    jmp addition

```
:::

:::{.column}

```asm
return_point2:

    mov dx, ax
    jmp done

addition:

    add ax, bx

    ; Where should we return?
    jmp return_point1

done:
    nop
```

:::

::::

---

### 3. CALL and RET Instructions

| Instruction | Description |
|---|---|
| `JMP` | กระโดดไปยังตำแหน่งที่กำหนด |
| `CALL` | บันทึก Return Address ลง Stack แล้วกระโดดไปยัง Procedure |
| `RET` | นำ Return Address จาก Stack กลับมาใช้ |
| `RETF` | กลับจาก Far Call โดยกู้คืน IP และ CS |

---

### Near CALL

- สำหรับการเรียก Procedure ภายใน Code Segment เดียวกันแบบ 16-bit


```asm
call procedure_name
```


---

### Near CALL (cont.)

- CPU จะดำเนินการดังนี้ :
    1. คำนวณ Address ของคำสั่งที่อยู่ถัดจาก CALL
    2. นำ Return IP ไปเก็บไว้ใน Stack
    3. เปลี่ยน IP ไปยังตำแหน่งเริ่มต้นของ Procedure

- Pseudocode

```c
return_address = next_instruction_ip;

SP = SP - 2;

write_word((SS << 4) + SP, return_address);

IP = procedure_address;
```

---

### Near RET

```asm
ret
```

---

### Near RET (cont.)

- CPU จะดำเนินการดังนี้
    1. อ่าน Return IP จากยอด Stack
    2. เพิ่ม SP ขึ้น 2 Bytes
    3. กลับไป Execute คำสั่งที่ Return IP ระบุ

- Pseudocode

```c
IP = read_word((SS << 4) + SP);

SP = SP + 2;
```

---

### เปรียบเทียบคำสั่ง

| Property | JMP | Near CALL | Near RET |
|---|---|---|---|
| เปลี่ยน IP | Yes | Yes | Yes |
| บันทึก Return Address | No | Yes | No |
| อ่าน Return Address จาก Stack | No | No | Yes |
| เปลี่ยน SP | No | -2 | +2 |
| เปลี่ยน Arithmetic FLAGS | No | No | No |

---

### Example 2 - Basic Procedure

:::{.notes}
examples/ex59.asm
:::

```asm
mov ax, 5
mov bx, 3

call addition

mov cx, ax

jmp done

addition:

    add ax, bx
    ret

done:
    nop
```

---

### Example 2 - Basic Procedure (cont.)

```bash
ndisasm -b 16 -o 0x7C00 build/disk.img | head -n 25
```

- OUTPUT

```txt
00007C1E  B80500            mov ax,0x5
00007C21  BB0300            mov bx,0x3
00007C24  E80400            call 0x7c2b
00007C27  89C1              mov cx,ax
00007C29  EB03              jmp 0x7c2e
00007C2B  01D8              add ax,bx
00007C2D  C3                ret
00007C2E  90                nop
```

---

### Example 2 - Basic Procedure (cont.)

| Address | Machine Code | Instruction |
|---|---|---|
|`7C1E`| B8 05 00 | `mov ax, 5` |
|`7C21`| BB 03 00 | `mov bx, 3` |
|`7C24`| E8 04 00 | `call addition` |
|`7C27`| 89 C1 | `mov cx, ax` |
|`7C29`| EB 03 | `jmp done` |
|`7C2B`| 01 D8 | `add ax, bx` |
|`7C2D`  | C3 | `ret` |
|`7C2E` | 90 | `nop` |

---

### Step 1 - Before CALL

::::{.columns}

:::{.column}
```asm
mov ax, 5
mov bx, 3
```
:::

:::{.column}
| Register | Value |
|---|---|
| AX | 0005 |
| BX | 0003 |
| CX | 0000 |
| IP | 7C24 |
| SP | 7C00 |
| SS | 0000 |
:::
::::

---

### Step 2 - Execute CALL


```asm
call addition
```

- คำสั่ง `CALL` อยู่ที่ `0x7C24` และมีขนาด 3 Bytes ดังนั้น Return Address คือ

$$
\begin{aligned}
Return\ IP&=0x7C24+3 \\
&=\boxed{0x7C27}
\end{aligned}
$$

- CPU จะ PUSH ค่านี้ลง Stack

$$
\begin{gathered}
SP=0x7C00-2=0x7BFE
\end{gathered}
$$

---

### Step 2 - Execute CALL

- Stack Layout

| Address | Data | Description |
|---|---|---|
| `0x7C00` | Boot Code | Initial SP |
| `0x7BFE` | 🟦 `7C27` | Return Address ← SP |

- จากนั้นเปลี่ยน IP ไปยัง Label addition

```
IP = 0x7C2B
SP = 0x7BFE
```

---

### Step 3 - Execute Procedure

```asm
add ax, bx
```

$$
\begin{gathered}
AX=5+3=8
\end{gathered}
$$

| Register | Value |
|---|---|
| AX | 0008 |
| BX | 0003 |
| IP | 7C27 |
| SP | 7BFE |

---

### Step 4 - Execute RET

```asm
ret
```

- CPU อ่านข้อมูลจาก `SS:SP` ดังนั้น

```
Memory[0x7BFE] = 0x7C27

IP = 0x7C27
SP = 0x7C00
```

- CPU จึงกลับไป Execute

```asm
mov cx, ax
```

---

### Example 3 - Multiple Procedure Calls

:::{.notes}
examples/ex60.asm
:::

::::{.columns}

:::{.column}
```asm
mov ax, 5
mov bx, 10

call addition

mov cx, ax

mov ax, 20
mov bx, 30

call addition

mov dx, ax

jmp done

```
:::

:::{.column}
```asm
addition:

    add ax, bx
    ret

done:
    nop
```
:::
::::

---

### 4. Parameter Passing

- มี 2 วิธี:
    1. Passing Parameters through Registers
    2. Passing Parameters through the Stack

---

### Example 4 - Register Parameters

:::{.notes}
examples/ex61.asm
:::

::::{.columns}

:::{.column}

```asm
mov ax, 10
mov bx, 20
mov cx, 30

call sum_three

mov dx, ax

jmp done
sum_three:

    add ax, bx
    add ax, cx
    ret
done:
    nop
```

:::

:::{.column}

```c
int sum_three(int a, int b, 
    int c)
{
    return a + b + c;
}

int main(void)
{
    int result = sum_three(
                    10, 
                    20, 30);
}
```

:::
::::

---

### Example 4 - Register Parameters (cont.)

- Parameter Mapping

| C Parameter | Assembly Register |
|---|---|
| a | AX |
| b | BX |
| c | CX |
| Return Value | AX |

- OUTPUT

```
AX = 60
DX = 60
```

---

### Example 4 - Register Parameters (cont.)

- ขัอดีและข้อจำกัด

| Advantages | Limitations |
|---|---|
| เข้าถึงข้อมูลผ่าน Register ได้โดยตรง | จำนวน Register มีจำกัด |
| ลดการอ่านและเขียน Memory สำหรับ Parameter | ต้องตกลงว่าแต่ละ Register ใช้ทำอะไร |
| เหมาะกับ Procedure ขนาดเล็ก | อาจเขียนทับ Register ที่ Caller ต้องใช้งานต่อ |

---

### Example 5 - Register Preservation

```asm
mov ax, 10
mov bx, 100

call double_value

mov cx, ax

jmp done

double_value:

    mov bx, 2
    mul bx

    ret
done:
    nop
```

---

### Example 5 - Register Preservation

- OUTPUT

| Register | Before CALL | After RET |
|---|---:|---:|
| AX | 10 | 20 |
| BX | 100 | 2 |
| CX หลังรับผลลัพธ์ | 0 | 20 |

- ปัญหา
    1. `BX` โดนเปลี่ยนค่า
    2. `mul bx` จะเก็บผลลัพธ์แบบ 32-bit ลงใน `DX:AX`

---

### Example 5 - Register Preservation (cont.)

:::{.notes}
examples/ex62.asm
:::

::::{.columns}

:::{.column}

```asm
mov ax, 10
mov bx, 100

call double_value

mov cx, ax

jmp done

double_value:

    push bx
    push dx

    mov bx, 2
    mul bx
```
:::

:::{.column}
```asm
    pop dx
    pop bx

    ret

done:
    nop
```

- OUTPUT

| Register | Before CALL | After RET |
|---|---:|---:|
| AX | 10 | 20 |
| BX | 100 | 100 |
| DX | 0 | 0 |

:::
::::

---

### 6. Passing Parameters through the Stack

- ในกรณีที่ต้องการส่ง Parameter หลายค่า เราสามารถใช้ Stack เป็นพื้นที่จัดเก็บข้อมูลได้

---

### Example 6 - Stack Parameters

```c
int add(int a, int b)
{
    return a + b;
}

int main(void)
{
    int result = add(10, 20);
}
```

---

### Example 6 - Stack Parameters (cont.)

- ส่ง Parameter จากขวาไปซ้าย
- Parameter แต่ละตัวมีขนาด 2 Bytes
- เก็บ Return Value ไว้ใน AX
- Caller เป็นผู้คืนพื้นที่ Parameter บน Stack

:::{.notes}
examples/ex63.asm
:::

::::{.columns}

:::{.column}
```asm
mov ax, 10
mov bx, 20

push bx            ; b
push ax            ; a

call addition

add sp, 4

mov cx, ax

jmp done

```
:::

:::{.column}
```asm
addition:

    push bp
    mov bp, sp

    mov ax, [bp+4]
    add ax, [bp+6]

    pop bp
    ret

done:
    nop
```
:::

::::


---

### Step 1 - Push Arguments

```asm
push bx
push ax
```

- Stack

| Address | Data | Description |
|---|---|---|
| 7C00 | Boot Code | Initial SP |
| 7C24 | 0014 | b = 20 |
| 7C25 | 000A | a = 10 ← SP |

---

### Step 2 - CALL Addition

```asm
call addition
```

- CPU จะเก็บ Return Address ลง Stack เพิ่มอีก 2 Bytes

| Address | Data | Description |
|---|---|---|
| 7C00 | Boot Code | Initial SP |
| 7C24 | 0014 | b = 20 |
| 7C25 | 000A | a = 10 |
| 7C29 | Return IP | ← SP |

---

### Step 3 - Save Base Pointer

```asm
push bp
mov bp, sp
```

- คำสั่งแรกคือการสำรองค่า `BP` เดิม
- คำสั่งที่สองกำหนดให้ `BP` ใช้เป็นจุดอ้างอิงของ Stack Frame ปัจจุบัน

---

### Step 3 - Save Base Pointer (cont.)

| Address | Data | Access |
|---|---|---|
| 7BFE | 0014 | `[bp+6]` |
| 7BFC | 000A | `[bp+4]` |
| 7BFA | Return IP | `[bp+2]` |
| 7BF8 | Old BP | `[bp]` ← BP, SP |

- ค่าใน Register

```txt
BP = 0x7BF8
SP = 0x7BF8
```

---

### Step 3 - Save Base Pointer (cont.)

| Address | Data | Access |
|---|---|---|
| 7BFE | 0014 | `[bp+6]` |
| 7BFC | 000A | `[bp+4]` |
| 7BFA | 7C29 (Return IP) | `[bp+2]` |
| 7BF8 | 0000 (Old BP) | `[bp]` ← BP, SP |

- ค่าใน Register

```txt
BP = 0x7BF8
SP = 0x7BF8
```

---

### Step 3 - Save Base Pointer (cont.)

- BP ใช้เป็นจุดอ้างอิงของ Stack Frame ปัจจุบัน

$$
\begin{gathered}
0x7BF8
\end{gathered}
$$

- Parameter `a`

$$
\begin{gathered}
0x7BF8+4=0x7BFC
\end{gathered}
$$

- Parameter `b`

$$
\begin{gathered}
0x7BF8+6=0x7BFE
\end{gathered}
$$

---

### Step 4 - Access Parameters

```asm
mov ax, [bp+4]
add ax, [bp+6]
```

- เนื่องจาก BP ใช้ SS เป็น Default Segment

```asm
mov ax, [ss:bp+4]
add ax, [ss:bp+6]
```

- ผลลัพธ์

$$
\begin{gathered}
AX=10+20=30
\end{gathered}
$$

---

### Step 5 - Restore BP and Return

```asm
pop bp
ret
```

| Instruction | SP | Description |
|---|---|---|
| Before POP | 7BF8 | Saved BP |
| `pop bp` | 7BFA | Restore BP |
| `ret` | 7BFC | Restore IP |

---

### Step 6 - Remove Parameters

- Parameter ทั้งสองตัวยังคงค้างอยู่ใน Stack 

```asm
add sp, 4
```

$$
\begin{aligned}
2\times2&=4\ Bytes \\
SP&=0x7BFC+4 \\
&=0x7C00
\end{aligned}
$$

- Stack จึงกลับสู่สถานะเริ่มต้น

---

### สรุปการเปลี่ยนแปลงของ SP

| Instruction | SP |
|---|---|
| Initial | 7C00 |
| `push bx` | 7BFE |
| `push ax` | 7BFC |
| `call addition` | 7BFA |
| `push bp` | 7BF8 |
| `mov bp, sp` | 7BF8 |
| `pop bp` | 7BFA |
| `ret` | 7BFC |
| `add sp, 4` | 7C00 |

---

### 7. Stack Frame

:::{.notes}
examples/ex64.asm
:::

- Stack Frame หรือ Activation Record คือบริเวณของ Stack ที่เกี่ยวข้องกับการเรียก Procedure หนึ่งครั้ง

- โดยทั่วไปอาจประกอบด้วย
    - Parameters
    - Return Address
    - Saved Base Pointer
    - Saved Registers
    - Local Variables
    - Temporary Values

---

### Example 7 - Local Variables


```c
int calculate(int a, int b)
{
    int x;
    int y;

    x = a + b;
    y = x + 5;

    return y;
}

int main(void)
{
    int result = calculate(10, 20);
}
```

---

### Example 7 - Local Variables (cont.)

:::{.notes}
examples/ex64.asm
:::

::::{.columns}

:::{.column}

```asm
mov ax, 10
mov bx, 20

push bx
push ax

call calculate

add sp, 4 ; restore sp 

mov cx, ax

jmp done
calculate:
    push bp
    mov bp, sp
    sub sp, 4
```
:::

:::{.column}
```asm
    mov ax, [bp+4]
    add ax, [bp+6]
    mov [bp-2], ax ; x = 30

    mov ax, [bp-2] ; x = 30
    add ax, 5      ; x = 35
    mov [bp-4], ax ;y = x = 35
    mov ax, [bp-4] ;x = y = 35

    mov sp, bp     ;restore sp
    pop bp         ;restore bp
    ret
done:
    nop
```
:::
::::

---

### 7.1 - Function Prologue

```asm
push bp
mov bp, sp
sub sp, 4
```

| Instruction | Purpose |
|---|---|
| `push bp` | สำรอง BP ของ Caller |
| `mov bp, sp` | สร้างจุดอ้างอิงของ Stack Frame |
| `sub sp, 4` | จองพื้นที่สำหรับ Local Variables 4 Bytes |

---

### Stack Frame Layout

- หลังจากคำนวณค่า x และ y แล้ว จะได้

| Physical Address | Offset from BP | Data | Description |
|---|---|---|---|
| 7BFE | BP + 6 | 20 | 🟦 Parameter b |
| 7BFC | BP + 4 | 10 | 🟦 Parameter a |
| 7BFA | BP + 2 | Return IP | 🟨 Return Address |
| 7BF8 | BP + 0 | Old BP | 🟨 Saved BP ← BP |
| 7BF6 | BP − 2 | 30 | 🟩 Local Variable x |
| 7BF4 | BP − 4 | 35 | 🟩 Local Variable y ← SP |

---

### การเข้าถึงข้อมูล

| C Expression | Assembly |
|---|---|
| `a` | `[bp+4]` |
| `b` | `[bp+6]` |
| `x` | `[bp-2]` |
| `y` | `[bp-4]` |

---

### ทำไมต้องมี BP ทั้งที่มี SP อยู่แล้ว?

- เพราะขณะ Procedure ทำงาน SP อาจเปลี่ยนแปลงได้ตลอดเวลา

```asm
push ax
push bx
pop bx
pop ax
```

- หากใช้ BP เป็นจุดอ้างอิงคงที่ เรายังคงสามารถเข้าถึง Parameter และ Local Variable ด้วย Offset เดิมได้

---

### 7.2 Function Epilogue

```asm
mov sp, bp
pop bp
ret
```

| Instruction | Purpose |
|---|---|
| `mov sp, bp` | คืนพื้นที่ Local Variables |
| `pop bp` | กู้คืน Base Pointer |
| `ret` | กลับไปยัง Caller |

---

### 8. Nested Procedure Call 

#### Example 8 - Nested Calls

:::{.notes}

examples/ex65.asm

- ดู asm code จาก ตำแหน่ง memory ได้

```
-exec x/i 0x7c24
```
- จะได้

```
0x7c24 <lesson+6>:	mov    ecx,eax
```

:::

::::{.columns}

:::{.column}

```asm
mov ax, 20

call function_a

mov cx, ax

jmp done

function_a:

    call function_b

    add ax, 10
    ret

```
:::

:::{.column}

```asm
function_b:

    add ax, 5
    ret

done:
    nop
```

:::

::::


:::{.notes}

| Operation (คำสั่งที่กำลังทำ) | ค่า SP | ข้อมูลในช่อง 7BFE | ข้อมูลในช่อง 7BFC | ความหมาย |
| :--- | :---: | :---: | :---: | :--- |
| **Initial** (เริ่มที่ `7C1E`) | `7C00` | — | — | Stack ว่าง |
| **`7C21`: `call function_a`** | `7BFE` | **`7C24`** | — | เก็บ Address บรรทัดถัดจาก `call` (`mov cx, ax`) |
| **`7C28`: `call function_b`** | `7BFC` | `7C24` | **`7C2B`** | เก็บ Address บรรทัดถัดจาก `call` (`add ax, 10`) |
| **`7C32`: `ret`** (ออกจาก B) | `7BFE` | `7C24` | `7C2B` *(ค้างไว้)* | อ่าน `7C2B` แล้วกระโดดกลับไปทำ `add ax, 10` |
| **`7C2E`: `ret`** (ออกจาก A) | `7C00` | `7C24` *(ค้างไว้)* | `7C2B` *(ค้างไว้)* | อ่าน `7C24` แล้วกระโดดกลับไปทำ `mov cx, ax` |

:::

---

### 9. Recursion

#### Example 9 - Recursion Summation

:::{.notes}
ใช้พื้นที่ไป 18 bytes เพราะมี return address 5 และ saved ax อีก 4 จะได้ (5+4) x 2 = 18 Bytes
:::

::::{.columns}

:::{.column}

```asm
mov ax, 4

call sum

mov cx, ax

jmp done

sum:

    cmp ax, 0
    je base_case

    push ax

    dec ax
    call sum

```
:::

:::{.column}
```asm{startFrom="18"}
    pop bx

    add ax, bx

    ret

base_case:

    mov ax, 0
    ret

done:
    nop
```
:::
::::

---

### Stack เมื่อเรียกถึง Base Case

| Address | Data | Description |
| :--- | :---: | :--- |
| 7BFE | `7C24` | Return to Main (`mov cx, ax`) |
| 7BFC | 4 | Saved n |
| 7BFA | `7C32` | Recursive CALL (`pop bx`) |
| 7BF8 | 3 | Saved n |
| 7BF6 | `7C32` | Recursive CALL (`pop bx`) |
| 7BF4 | 2 | Saved n |
| 7BF2 | `7C32` | Recursive CALL (`pop bx`) |
| 7BF0 | 1 | Saved n |
| 7BEE | `7C32` | Recursive CALL (`pop bx`) ← SP |

---

### 10. Calling Convention

- Calling Convention คือข้อตกลงระหว่าง Caller และ Callee ในการเรียก Procedure

- สิ่งที่ต้องตกลงร่วมกันประกอบด้วย
    - ส่ง Parameter ผ่าน Register หรือ Stack
    - ลำดับการส่ง Parameter
    - ตำแหน่งที่เก็บ Return Value
    - Register ใดต้องได้รับการกู้คืน
    - ใครเป็นผู้คืนพื้นที่ Parameter บน Stack

---

### Caller Cleanup vs Callee Cleanup

- Caller Cleanup

```asm
push bx
push ax

call addition

add sp, 4
```

- Procedure ลงท้ายด้วย

```asm
ret
```

---

### Callee Cleanup

```asm
push bx
push ax

call addition
```

- Procedure ลงท้ายด้วย

```asm
ret 4
```

`ret 4` จะดึง Return Address จาก Stack และปรับ SP เพิ่มอีก 4 Bytes เพื่อคืนพื้นที่ Parameter

---

### 11. Incorrect Stack Management

#### Example 10 — Unbalanced Stack

::::{.columns}

:::{.column}

```asm
mov ax, 10

call calculate

mov cx, ax

jmp done

```
:::

:::{.column}
```asm
calculate:
    push bx
    mov bx, 5
    add ax, bx

    ; Missing pop bx
    ret
done:
    nop
```
:::
::::

- สมมติว่า BX มีค่าเริ่มต้นเป็นศูนย์ตาม Template

---

### Stack ก่อน RET

| Address | Data | Description |
|---|---|---|
| 7BFE | Return IP | Correct Return Address |
| 7BFC | 0000 | Saved BX ← SP |

- เมื่อ Execute `RET` CPU จะอ่านข้อมูลจากยอด Stack

```
IP = 0x0000
```

- CPU จึงไม่กลับไปยังคำสั่ง mov cx, ax ตามที่ตั้งใจไว้

---

## Software Interrupt, Interrupt Vector Table and BIOS Service

---

### 1. What is an Interrupt?

::::{.columns}

:::{.column}

- Interrupt เป็นกลไกที่ทำให้ CPU สามารถเปลี่ยนเส้นทางการทำงานไปยังชุดคำสั่งสำหรับจัดการเหตุการณ์หรือให้บริการบางอย่างได้

- ชุดคำสั่งดังกล่าวเรียกว่า Interrupt Service Routine (ISR) หรือ Interrupt Handler

- ภาพนี้แสดงกรณีที่ Handler ทำงานเสร็จแล้วกลับมายังโปรแกรมเดิมตามปกติ

:::

:::{.column}
![](./interrupt_service_routine.png){width="50%"}
:::
::::

---

### 2. Types of Interrupts and Exceptions

| Type | Source | Example |
|---|---|---|
| Hardware Interrupt | Hardware Device | Keyboard, Timer, Disk |
| Software Interrupt | Program Instruction | `INT 0x10`, `INT 0x13` |
| Exception | CPU ตรวจพบเหตุการณ์ระหว่างประมวลผล | Divide Error, Invalid Opcode, Page Fault |

---

### 2.1 Hardware Interrupt

- เกิดจากอุปกรณ์ Hardware ส่งสัญญาณแจ้ง CPU

- ตัวอย่าง
    - ผู้ใช้กด Keyboard
    - Timer ทำงานครบช่วงเวลา
    - อุปกรณ์ Disk ทำงานเสร็จ
    - Network Interface ได้รับข้อมูล

---

### 2.1 Hardware Interrupt (cont.)

- โดยทั่วไป Hardware Interrupt เป็นเหตุการณ์แบบ Asynchronous เมื่อพิจารณาจากลำดับคำสั่งของโปรแกรมที่กำลังทำงาน

![](hardware_interrupt.png){width="70%"}

---

### 2.2 Software Interrupt (cont.)

- เกิดจากโปรแกรม Execute คำสั่ง INT โดยตรง โดยโปรแกรมเป็นผู้กำหนดว่าจะเรียก Interrupt ณ ตำแหน่งใด

```asm
int 0x10
```

```asm
int 0x13
```

```asm
int 0x16
```

---

### 2.3 Exception

- เกิดจาก CPU ตรวจพบเหตุการณ์ระหว่างการประมวลผลคำสั่ง ซึ่ง CPU จะเกิด Divide Error Exception ซึ่งใช้ Vector หมายเลข 0

```asm
mov ax, 10
xor dx, dx
mov bx, 0

div bx
```

---

### เปรียบเทียบ

| Property | Hardware Interrupt | Software Interrupt | Exception |
|---|---|---|---|
| ผู้ทำให้เกิด | Hardware | Programmer | CPU |
| ลักษณะทั่วไป | Asynchronous | Synchronous | Synchronous |
| เกิดจากคำสั่ง INT | No | Yes | No |
| ตัวอย่าง | Timer | BIOS Service | Divide Error |
| ถูกระงับด้วย CLI | Maskable IRQ เท่านั้น | No | No |

---

### CALL vs. INT

- Procedure Call คือ CPU จะบันทึก Return Address ลง Stack และกระโดดไปยัง Procedure

```asm
call addition
```

- Software Interrupt คือ CPU จะบันทึกสถานะเพิ่มเติมและค้นหาตำแหน่ง Interrupt Handler จากตารางที่

```asm
int 0x10
```

---

### CALL vs. INT (cont.)

| Property | Near CALL | INT ใน Real Mode |
|---|---|---|
| Destination | Procedure Address | Interrupt Vector |
| Save IP | Yes | Yes |
| Save CS | No | Yes |
| Save FLAGS | No | Yes |
| Stack Usage เริ่มต้น | 2 Bytes | 6 Bytes |
| Return Instruction | RET | IRET |
| เปลี่ยน IF และ TF | No | Clear |

---

### ตัวอย่างเปรียบเทียบ

```asm
call print_char
```

- กับ

```asm
int 0x10
```

- CPU รู้ได้อย่างไรว่าคำสั่ง INT 0x10 จะต้องกระโดดไปยัง Memory Address ใด?

คำตอบคือ `Interrupt Vector Table`

---

### 4. Interrupt Vector Table (IVT)

- ในสภาพแวดล้อม Real Mode ของ Legacy BIOS โดยทั่วไปจะมี Interrupt Vector Table อยู่บริเวณต้นสุดของ Physical Memory `0x00000 – 0x003FF` ซึ่งแต่ละรายการมีขนาด 4 bytes

- IVT ประกอบด้วย Interrupt Vector จำนวน 256 รายการ $2^8=256$

::::{.columns}
:::{.column}

| Component | Size |
|---|---:|
| Offset (IP) | 2 Bytes |
| Segment (CS) | 2 Bytes |
| Total | 4 Bytes |

:::
:::{.column}

- ดังนั้นขนาดรวมของ IVT คือ

$$
\begin{aligned}
256\times4&=1024\ Bytes \\
&=\boxed{1\ KiB}
\end{aligned}
$$

:::

::::

---

### Real Mode Memory Layout

- เราไม่ควรเขียนข้อมูลลง Address 0x0000 โดยไม่พิจารณาว่ามีอะไรอยู่ใน Memory บริเวณนั้น

| Physical Address | Memory Usage |
|---|---|
| `0x00000 – 0x003FF` | 🟥 Interrupt Vector Table |
| `0x00400 – 0x004FF` | BIOS Data Area |
| `0x00500 – 0x07BFF` | RAM และพื้นที่ Stack ของ Lab |
| `0x07C00 – 0x07DFF` | 🟦 Boot Sector |
| `0x07E00` ขึ้นไป | RAM และพื้นที่อื่นตาม Memory Map |

---

### 4.1 IVT Structure

| Interrupt Number | IVT Address | Description |
|---|---|---|
| `0x00` | `0x0000` | Divide Error |
| `0x01` | `0x0004` | Debug |
| `0x02` | `0x0008` | Non-Maskable Interrupt |
| `0x03` | `0x000C` | Breakpoint |
| `0x08` | `0x0020` | Timer IRQ ใน Legacy BIOS mapping |

---

### 4.1 IVT Structure (cont.)

| Interrupt Number | IVT Address | Description |
|---|---|---|
| `0x09` | `0x0024` | Keyboard IRQ ใน Legacy BIOS mapping |
| `0x10` | `0x0040` | BIOS Video Services |
| `0x13` | `0x004C` | BIOS Disk Services |
| `0x16` | `0x0058` | BIOS Keyboard Services |
| `0x1A` | `0x0068` | BIOS Time Services |

---

### 4.1 IVT Structure (cont.)

| Interrupt Number | IVT Address | Description |
|---|---|---|
| `0x21` | `0x0084` | DOS Services เมื่อมี DOS |
| `0x60` | `0x0180` | ใช้สำหรับตัวอย่าง Custom Interrupt |
| `0xFF` | `0x03FC` | Last Vector |


---

### 4.2 Calculating IVT Address

- เนื่องจากแต่ละรายการมีขนาด 4 Bytes และ IVT ใน Lab นี้เริ่มที่ Address 0

$$
\begin{aligned}
\boxed{IVT\ Entry\ Address=Interrupt\ Number\times4}
\end{aligned}
$$




---

### 4.2 Calculating IVT Address (cont.)

- ตัวอย่าง

```asm
int 0x10
```

$$
\begin{gathered}
0x10\times4=0x40
\end{gathered}
$$

::::{.columns}
:::{.column}
- ดังนั้น CPU จะอ่านข้อมูลใน Memory ตั้งแต่ `0x0040` ถึง `0x0043`
:::

:::{.column}

| Address | Description |
|---|---|
| `0x0040` | Offset Low Byte |
| `0x0041` | Offset High Byte |
| `0x0042` | Segment Low Byte |
| `0x0043` | Segment High Byte |

:::
::::

---

### Example 1 — Reading the Interrupt Vector Table

::::{.columns}

:::{.column}
```asm
xor ax, ax
mov ds, ax

mov bx, 0x0040

mov ax, [bx]
mov cx, [bx+2]

nop
```
:::

:::{.column}

- ในตัวอย่างนี้ 

| Register | Description |
|---|---|
| DS | Segment ของ IVT |
| BX | Offset ของ IVT Entry |
| AX | Handler Offset |
| CX | Handler Segment |
:::

::::

---

### Example 1 — Reading the Interrupt Vector Table

:::{.notes}

- อ่านค่า

```
-exec x/4xb 0x0040
```

หรือ 

```
-exec x/2xh 0x0040
```

:::

- สมมุติอ่านค่าได้ (ค่าจริงขึ้นอยู่กับ BIOS ที่ QEMU ใช้งาน)

```
0x0040:  0x1234  0xf000
```

- ดังนั้น Interrupt Handler จะมี Logical Address 

$$
\begin{aligned}
Physical\ Address&=(0xF000\times16)+0x1234 \\
&=0xF0000+0x1234 \\
&=\boxed{0xF1234}
\end{aligned}
$$

---

### Example 1 — Reading the Interrupt Vector Table (cont.)

![](ivt_example1.png){width="40%"}


---

### Example 2 — Reading Multiple Interrupt Vectors

:::{.notes}
examples/ex68.asm
:::


```asm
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
```

| Interrupt | Offset Register | Segment Register | Logical Address |
|---|---|---|---|
| INT 0x10 | AX | BX | BX:AX |
| INT 0x13 | CX | DX | DX:CX |
| INT 0x16 | SI | DI | DI:SI |

---

### 5. How Does INT Work?

::::{.columns}

:::{.column width="30%"}
```asm
mov ah, 0x0E
mov al, 'H'
mov bh, 0

int 0x10

nop
```
:::

:::{.column}
- สมมติว่าคำสั่งแรกเริ่มที่ 0x7C18

| Address | Machine Code | Instruction |
|---|---|---|
| 7C18 | B4 0E | `mov ah, 0x0E` |
| 7C1A | B0 48 | `mov al, 'H'` |
| 7C1C | B7 00 | `mov bh, 0` |
| 7C1E | CD 10 | `int 0x10` |
| 7C20 | 90 | `nop` |
:::

::::

---

### Step 1 — Before INT

- Return IP คือ Address ของคำสั่งถัดจาก INT คือ `0x7C20`

| Register | Value |
|---|---|
| AX | 0E48 |
| BX | 0000 |
| CS | 0000 |
| IP | 7C1E |
| SS | 0000 |
| SP | 7C00 |

---

### Step 2 — Save FLAGS

- CPU บันทึก FLAGS ลง Stack และเคลียร์ IF (Interrupt Enable Flag — บิตที่ 9) กับ TF (Trap Flag — บิตที่ 8) สำหรับการเข้า Handler

$$
\begin{gathered}
SP=0x7C00-2=0x7BFE
\end{gathered}
$$

| Address | Data |
|---|---|
| 7C00 | Boot Code |
| 7BFE | Saved FLAGS ← SP |

---

### Step 3 — Save CS

$$
\begin{gathered}
SP=0x7BFE-2=0x7BFC
\end{gathered}
$$

| Address | Data |
|---|---|
| 7BFE | Saved FLAGS |
| 7BFC | 0000 ← SP |

---

### Step 4 — Save Return IP

$$
\begin{gathered}
SP=0x7BFC-2=0x7BFA
\end{gathered}
$$

| Address | Data | Description |
|---|---|---|
| 7BFE | FLAGS | Saved FLAGS |
| 7BFC | 0000 | Saved CS |
| 7BFA | 7C20 | Return IP ← SP |

---

### Step 5 — Load Interrupt Handler Address

- CPU ใช้หมายเลข Interrupt เพื่อค้นหา CS และ IP ใหม่ใน IVT จากนั้นเริ่ม Execute Interrupt Handler

```
IP = Memory16[0x0040]
CS = Memory16[0x0042]
```

---

### Step 6 — Return from Interrupt

- เมื่อ Handler ทำงานเสร็จ จะใช้ `iret` เพื่อกู้คืนสถานะตามลำดับ

```asm
iret
```

| Operation | SP After |
|---|---|
| Restore IP | 7BFC |
| Restore CS | 7BFE |
| Restore FLAGS | 7C00 |

- CPU จึงกลับไป Execute คำสั่ง

```asm
nop
```

---

### สรุปการทำงาน

**ข้อควรระวัง** CPU เก็บ `FLAGS`, `CS` และ `IP` ให้อัตโนมัติสำหรับการเรียก Software Interrupt แบบนี้ ส่วน `AX`, `BX`, `CX` และ `DX` เป็นหน้าที่ของ Handler ที่จะสำรองและกู้คืนตามข้อตกลงของบริการ

![](interrupt_summary.png)

---

### 6. BIOS Services

- BIOS ย่อมาจาก Basic Input/Output System เป็น Firmware ที่จัดเตรียมบริการพื้นฐานสำหรับติดต่อ Hardware ในสภาพแวดล้อม Legacy BIOS

| Interrupt | Service |
|---|---|
| `INT 0x10` | Video Services |
| `INT 0x11` | Equipment Information |
| `INT 0x12` | Conventional Memory Size |
| `INT 0x13` | Disk Services |
| `INT 0x14` | Serial Port Services |
| `INT 0x16` | Keyboard Services |
| `INT 0x17` | Printer Services |
| `INT 0x1A` | Time Services |

---

### Service Selection

- Interrupt Number หนึ่งหมายเลขสามารถให้บริการได้หลาย Function

- ตัวอย่าง `INT 0x10`

| AH | Function |
|---|---|
| `0x00` | Set Video Mode |
| `0x02` | Set Cursor Position |
| `0x03` | Get Cursor Position |
| `0x06` | Scroll Window Up |
| `0x09` | Write Character and Attribute |
| `0x0E` | Teletype Output |
| `0x13` | Write String |

---

### ตัวอย่าง

- แนวคิดนี้เชื่อมโยงกับการส่งหมายเลขบริการและ Parameter ให้ System Call ของ OS ในภายหลังได้

::::{.columns}

:::{.column}

```asm
mov ah, 0x0E
mov al, 'A'
mov bh, 0

int 0x10
```
:::

:::{.column}
| Component | Meaning |
|---|---|
| `0x10` | หมายเลขบริการ Video |
| `AH = 0x0E` | เลือก Teletype Function |
| `AL = 'A'` | ข้อมูลที่ต้องการแสดง |
| `BH = 0` | Video Page |
:::
::::

---

### Example 3 — Display a Character

:::{.notes}
examples/ex69.asm


- ทดลองเปลี่ยนค่า AL

```asm
mov al, 65
```

```asm
mov al, 0x41
```

```asm
mov al, 'A'
```

:::

::::{.columns}

:::{.column}
```asm
mov ah, 0x0E
mov al, 'A'
mov bh, 0

int 0x10

nop
```
:::

:::{.column}
- OUTPUT

```
A
```
:::

::::

---

### Example 4 - Display HI

:::{.notes}
examples/ex70.asm

:::

::::{.columns}
:::{.column}

```asm
mov ah, 0x0E
mov al, 'H'
mov bh, 0

int 0x10

mov ah, 0x0E
mov al, 'I'
mov bh, 0

int 0x10

nop
```
:::

:::{.column}

```
HI
```


:::
::::

---

### Example 5 — New Line and ASCII Control Characters

:::{.notes}


| ASCII Code | Name | Meaning |
|---|---|---|
| `0x07` | BEL | Bell |
| `0x08` | BS | Backspace |
| `0x0A` | LF | Line Feed |
| `0x0D` | CR | Carriage Return |
:::

::::{.columns}

:::{.column}
```asm
mov ah, 0x0E
mov bh, 0

mov al, 'A'
int 0x10

mov al, 0x0D
int 0x10

mov al, 0x0A
int 0x10

mov al, 'B'
int 0x10

nop
```
:::
:::{.column}
- OUTPUT

```
A
B
```
:::
::::

---

### Example 6 — Creating a Print Procedure

::::{.columns}

:::{.column}

```asm
mov al, 'H'
call print_char

mov al, 'I'
call print_char

mov al, '!'
call print_char

jmp done

```

- OUTPUT

```
HI!
```
:::

:::{.column}

```asm

print_char:

    push ax
    push bx

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    pop bx
    pop ax

    ret
done:
    nop

```
:::
::::

---

### 8. String Processing

- คำสั่งประกาศข้อมูลใน NASM

| Directive | Description | Example |
|---|---|---|
| DB | Define Byte | `db 10` |
| DW | Define Word | `dw 1000` |
| DD | Define Doubleword | `dd 100000` |
| DQ | Define Quadword | `dq 1000000` |

---

### 8. String Processing (cont.)

- ตัวอย่าง

```asm
message:
    db 'HELLO', 0
```

- เนื่องจาก boot.asm ของเรากำหนด DS เป็นศูนย์และ Linker กำหนดตำแหน่งโปรแกรมเริ่มต้นที่ 0x7C00 เราจึงสามารถใช้ Label เพื่ออ้างถึงข้อความภายใน Boot Sector ได้

- Memory Layout

| Offset | Character | Hexadecimal |
|---:|---|---|
| 0 | H | 48 |
| 1 | E | 45 |
| 2 | L | 4C |
| 3 | L | 4C |
| 4 | O | 4F |
| 5 | NUL | 00 |

---

### Example 7 — Printing a String

:::{.notes}

examples/ex73.asm

```c
char message[] = "HELLO WORLD";

char *p = message;

while (*p != '\0')
{
    putchar(*p);
    p++;
}
```

| Assembly | C |
|---|---|
| `mov si, message` | `p = message;` |
| `mov al, [si]` | `c = *p;` |
| `cmp al, 0` | `c == '\0'` |
| `je done` | ออกจาก Loop |
| `int 0x10` | `putchar(c);` เชิงหน้าที่ |
| `inc si` | `p++;` |

:::

::::{.columns}

:::{.column}

```asm
mov si, message

print_loop:

    mov al, [si]

    cmp al, 0
    je done

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    inc si

    jmp print_loop
```
:::

:::{.column}
```asm
message:
    db 'HELLO WORLD', 0 
    ; , 0 คือ NULL ต้องใส่

done:
    nop
```

- OUTPUT

```txt
HELLO WORLD
```
:::
::::

---

### Example 8 — LODSB Instruction

:::{.notes}
examples/ex74.asm
:::

::::{.columns}

:::{.column}

```asm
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


```
:::
:::{.column}

```asm
    ; BIOS Teletype output
    mov ah, 0x0E    
    mov bh, 0
    int 0x10

    jmp print_loop
message:
    db 'Operating Systems', 0

done:
    nop
```
- ผลลัพธ์:

```
Operating Systems
```

:::
::::

---

### Example 8 — LODSB Instruction (cont.)


- x86 มีคำสั่งสำหรับอ่านข้อมูลจาก String โดยเฉพาะคือ `lodsb` ซึ่งจะทำงาน 2 อย่างพร้อมกันในคำสั่งเดียว คือ อ่านข้อมูล 1 ไบต์จาก `[ds:si]` มาใส่ใน `al` แล้ว เลื่อนค่า `si` ไปยังตัวถัดไปโดยอัตโนมัติ

- เมื่อ DF = 0 จะมีผลเชิงแนวคิดเท่ากับ:

```asm
mov al, [ds:si]
inc si
```

- ข้อดีอีกอย่างคือ lodsb ไม่เปลี่ยน Arithmetic FLAGS (ขณะที่ inc si จะไปเปลี่ยนบาง Flags เช่น ZF, OF, SF)

---

### Example 8 — LODSB Instruction (cont.)

- ทิศทางการเลื่อน SI ขึ้นอยู่กับ Direction Flag (DF)

| ค่า DF | การทำงานของ lodsb | ความหมาย |
| --- | --- | --- |
| 0 | SI = SI + 1 | อ่าน เดินหน้า (จากซ้ายไปขวา) |
| 1 | SI = SI - 1 | อ่าน ถอยหลัง (จากขวาไปซ้าย) |

---

### Example 8 — LODSB Instruction (cont.)

- เพื่อให้มั่นใจว่าโปรแกรมจะอ่านสตริงเดินหน้าเสมอ (เผื่อมีโค้ดก่อนหน้าตั้ง DF = 1 ค้างไว้) เราจึงต้องใส่คำสั่ง cld (Clear Direction Flag) เพื่อบังคับให้ DF = 0 ไว้ก่อนเริ่มลูป

```asm
cld             ; ตั้งค่า DF = 0 เพื่อให้ lodsb เพิ่มค่า SI (เดินหน้า)
```

---

### ทำไมต้องใช้ test al, al (เทียบกับ cmp al, 0)

- คำสั่ง test al, al จะให้ CPU ทำ Bitwise AND ระหว่าง AL กับ AL ภายใน แล้วปรับปรุง FLAGS โดย ไม่เขียนผลลัพธ์กลับไปทับค่าเดิมใน AL:

$$
\begin{gathered}
\text{Result} = \text{AL} \text{ AND } \text{AL}
\end{gathered}
$$


| AL | Result | ZF | ความหมาย |
| :--- | :--- | :--- | :--- |
| 00 | 00 | 1 | เป็นศูนย์ (จบสตริง) |
| 41 ('A') | 41 | 0 | ไม่เป็นศูนย์ |
| FF | FF | 0 | ไม่เป็นศูนย์ |

---

### ทำไมต้องใช้ test al, al (เทียบกับ cmp al, 0) (cont.)

- ดังนั้น ทั้งสองรูปแบบนี้จึงใช้ตรวจสอบว่า AL เป็นศูนย์ได้เหมือนกัน:

```asm
; แบบที่ 1
cmp al, 0
je done

; แบบที่ 2 (นิยมใช้ใน Assembly เพราะโค้ดสั้นกว่า)
test al, al
jz done
```

---

### 9. BIOS Keyboard Services

- BIOS จัดเตรียมบริการสำหรับรับข้อมูลจาก Keyboard ผ่าน

```asm
int 0x16
```
| AH | Function |
|---|---|
| `0x00` | รอและอ่าน Key |
| `0x01` | ตรวจสอบว่ามี Key รออยู่หรือไม่ |
| `0x02` | อ่านสถานะ Shift Keys |
| `0x10` | Enhanced Keyboard Read |

- เมื่อใช้ AH = 0x00 ผลลัพธ์โดยทั่วไปจะถูกส่งกลับผ่าน AX

| Register | Description |
|---|---|
| AL | ASCII Code |
| AH | Keyboard Scan Code |

---

### Example 9 — Read and Display a Character

:::{.notes}
examples/ex75.asm

```c
int c = getchar();

putchar(c);
```
:::

- โปรแกรมจะรอรับคำสั่งจาก Keyboard ได้แค่ 1 ตัวอักษร

```asm
sti

mov ah, 0x00 ; เลือก teletype mode เป็นรอรับค่า keyboard 

int 0x16

mov ah, 0x0E ; เลือก teletype mode เป็นออกจอ
mov bh, 0    ; video page = 0

int 0x10

cli

nop
```

---

### ทำไมจึงเพิ่ม STI?

- ตัวอย่างก่อนหน้าจะใช้ `CLI` ซึ่งเป็นการปิดรับ Hardware Interrupt 
- และ `int 0x16` จะเป็นการเรียกใช้ Software Interrupt 
- ถ้ามีการใช้ `CLI` ก่อนการใช้ `int 0x16` ก็เท่ากับเป็นการทำให้ `IF = 0` จึงปิดการรับ Maskable Hardware Interrupt
- ซึ่งการรับ Keyboard Input ของ BIOS อาศัยกลไก Hardware Interrupt ในการนำข้อมูลมาเก็บใน Keyboard Buffer 
- ดังนั้นการปิดรับ Maskable Hardware Interrupt ก่อนจะทำให้ไม่สามารถเก็บค่าใน Keyboard Buffer ได้

---

### Example 10 — Keyboard Echo

- โปรแกรมจะรับข้อมูลจาก Keyboard และแสดงกลับบนหน้าจอจนกระทั่งผู้ใช้กด Enter

:::{.notes}
examples/ex76.asm

```c
int c;

while ((c = getchar()) != '\n' && c != EOF)
{
    putchar(c);
}
```
:::

```asm
sti

read_loop:

    mov ah, 0x00
    int 0x16

    cmp al, 0x0D
    je done

    mov ah, 0x0E
    mov bh, 0

    int 0x10

    jmp read_loop

done:
    cli
    nop
```

---

### 10. Interrupt Flag — CLI and STI

- Interrupt Flag (IF) อยู่ที่ Bit 9

| Instruction | Operation | Description |
|---|---|---|
| CLI | IF = 0 | ปิดการรับ Maskable Hardware Interrupt |
| STI | IF = 1 | เปิดการรับ Maskable Hardware Interrupt |
| PUSHF | Save FLAGS | สำรองสถานะ FLAGS |
| POPF | Restore FLAGS | กู้คืนสถานะ FLAGS ใน Real Mode |
| IRET | Restore Return State | กู้คืน IP, CS และ FLAGS |

---

### Example 11 - Interrupt Flag

- Try debugging

:::{.notes}
examples/ex77.asm

- debug

```
"IF", ($eflags >> 9) & 1
```
:::

```asm
cli

nop

sti       

nop

cli

nop
```

---

### Interrupt ที่ได้รับผลกระทบจาก CLI

- การรับ Hardware IRQ ยังขึ้นอยู่กับการตั้งค่า Interrupt Controller และสถานะของอุปกรณ์ด้วย

| Event | IF = 0 | IF = 1 |
|---|---|---|
| Timer IRQ | ระงับการรับ | รับได้ |
| Keyboard IRQ | ระงับการรับ | รับได้ |
| Software INT | เรียกได้ | เรียกได้ |
| Divide Error | เกิดได้ | เกิดได้ |
| NMI | รับได้ | รับได้ |

---

### 11. Creating a Custom Interrupt Handler

- สร้าง  Vector 0x60

```asm
int 0x60
```

---

### Step 1- Calculate IVT Entry

$$
\begin{gathered}
0x60\times4=0x180
\end{gathered}
$$

| Address | Description |
|---|---|
| `0x0180` | Handler Offset |
| `0x0182` | Handler Segment |

---

### Step 2 — Create Interrupt Handler

- เมื่อเรียกใช้ Interrupt นี้ เราต้องการให้ AX เพิ่มขึ้น 1

```asm
my_interrupt:

    inc ax

    iret
```

---

### Example 12 — Custom Software Interrupt

:::{.notes}

examples/ex78.asm

- Debug old_offset, old_segment

```
-exec x/xh &old_offset
-exec x/xh &old_segment
```

:::


::::{.columns}

:::{.column}

```asm
cli
xor ax, ax
mov ds, ax

; Save original interrupt vector
mov ax, [0x0180]
mov [old_offset], ax

mov ax, [0x0182]
mov [old_segment], ax
; Install our interrupt handler

mov word [0x0180], my_interrupt
; cpu จะทำการ Far Call จาก CS:IP
mov ax, cs 
mov [0x0182], ax
```

:::

:::{.column}

```asm
; Test interrupt
mov ax, 10
int 0x60
int 0x60
int 0x60
mov cx, ax
; Restore original interrupt vector
mov bx, [old_offset]
mov [0x0180], bx
mov bx, [old_segment]
mov [0x0182], bx
jmp done
my_interrupt:

    inc ax
    iret
```

:::
::::

---

### Example 12 — Custom Software Interrupt (cont.)

```asm
old_offset:
    dw 0

old_segment:
    dw 0

done:
    nop
```

---

### การทำงาน

![](custom_ivt.png){width="40%"}

---

### Example 13 — Creating Multiple Interrupt Functions



- custom int 0x60 โดยมี AH เป็น mode

| Interrupt | AH | Function |
|---|---|---|
| `0x60` | 0x01 | Addition |
| `0x60` | 0x02 | Subtraction |
| `0x60` | 0x03 | Increment |

---

### Example 13 — Creating Multiple Interrupt Functions (cont.)

- การส่ง Parameter

| Register | Purpose |
|---|---|
| AH | Function Number |
| BX | First Operand |
| CX | Second Operand |
| DX | Return Value |


---

### Example 13 — Creating Multiple Interrupt Functions (cont.)

:::{.notes}
examples/ex79.asm
:::

::::{.columns}

:::{.column}

```asm
cli

xor ax, ax
mov ds, ax

; Save original vector

mov ax, [0x0180]
mov [old_offset], ax

mov ax, [0x0182]
mov [old_segment], ax


```

:::

:::{.column}

```asm
; Install handler

mov word [0x0180], service_handler

mov ax, cs
mov [0x0182], ax

; Service 1: Addition

mov bx, 20
mov cx, 5

mov ah, 0x01
int 0x60

mov si, dx

```

:::
::::

---

::::{.columns}

:::{.column}

```asm
; Service 2: Subtraction

mov ah, 0x02
int 0x60

mov di, dx

; Service 3: Increment

mov ah, 0x03
int 0x60

```
:::
:::{.column}

```asm
; Restore original vector

mov ax, [old_offset]
mov [0x0180], ax

mov ax, [old_segment]
mov [0x0182], ax

jmp done

```
:::

::::

---

::::{.columns}

:::{.column}

```asm
service_handler:

    cmp ah, 0x01
    je service_add

    cmp ah, 0x02
    je service_sub

    cmp ah, 0x03
    je service_inc

    mov dx, 0xFFFF
    iret

```
:::

:::{.column}

```asm
service_add:

    mov dx, bx
    add dx, cx
    iret

service_sub:

    mov dx, bx
    sub dx, cx
    iret

service_inc:

    mov dx, bx
    inc dx
    iret

```
:::
::::

---


```asm
old_offset:
    dw 0

old_segment:
    dw 0

done:
    nop
```

---

### Example 13 — Creating Multiple Interrupt Functions (cont.)

- OUTPUT

| Register | Decimal | Description |
|---|---:|---|
| SI | 25 | 20 + 5 |
| DI | 15 | 20 − 5 |
| DX | 21 | 20 + 1 |

---

## Boot Process and Bootloader

---

### 1. Bootstrapping

- Bootstrapping คือกระบวนการเริ่มต้นระบบคอมพิวเตอร์ โดยใช้โปรแกรมเริ่มต้นขนาดเล็กเพื่อเตรียมระบบและโหลดโปรแกรมที่มีความสามารถมากขึ้นตามลำดับ

:::{.notes}

1. โปรแกรมขนาดเล็กสุด (Firmware): BIOS / UEFI ที่ฝังอยู่ในชิปบนเมนบอร์ด มีหน้าที่แค่ตรวจเช็กฮาร์ดแวร์พื้นฐานและหาว่าโปรแกรมถัดไปอยู่ที่ไหน

2. โปรแกรมขนาดกลาง (Bootloader): MBR / EFI Bootloader มีขนาดใหญ่ขึ้นมานิดหน่อย พอที่จะเข้าใจระบบไฟล์ (File System) และสามารถดึงไฟล์ Kernel ขึ้นมาบน RAM ได้

3. โปรแกรมขนาดใหญ่และมีความสามารถสูงสุด (OS Kernel & User-space): เมื่อ Kernel ถูกโหลดขึ้นมาแล้ว ระบบจะมีความสามารถเต็มรูปแบบในการจัดการทรัพยากรและรันแอปพลิเคชันต่างๆ
:::

---

![](boot_process.png)

---

### 2. CPU Reset and Reset Vector

- เมื่อเปิดเครื่องคอมพิวเตอร์ CPU จะเข้าสู่สถานะเริ่มต้นที่กำหนดโดยสถาปัตยกรรม Hardware

- CPU จำเป็นต้องทราบว่าจะเริ่ม Fetch คำสั่งแรกจากตำแหน่งใด ตำแหน่งดังกล่าวเรียกว่า Reset Vector

- สำหรับ Intel 8086 ดั้งเดิม

| Register | Initial Value |
|---|---|
| CS | FFFF |
| IP | 0000 |

---

### 2. CPU Reset and Reset Vector (cont.)


$$
\begin{aligned}
Physical\ Address&=(CS\times16)+IP \\
&=(0xFFFF\times16)+0x0000 \\
&=\boxed{0xFFFF0}
\end{aligned}
$$

:::{style="font-size: 0.75em"}
- สำหรับ CPU x86 รุ่น 80386 เป็นต้นมาโดยทั่วไป Reset Vector อยู่ที่ Physical Address `0xFFFFFFF0` โดยใช้สถานะพิเศษของ CS Base หลัง Reset
:::

| CPU | Reset Vector |
|---|---|
| Intel 8086 | `0x000FFFF0` |
| Intel 80286 | `0x00FFFFF0` |
| Intel 80386 และ x86 รุ่นใหม่โดยทั่วไป | `0xFFFFFFF0` |

---

### 3. BIOS — Basic Input/Output System

- BIOS เป็น Firmware ที่จัดเก็บอยู่ในหน่วยความจำแบบ Non-volatile เช่น Flash Memory บน Mainboard

- หน้าที่สำคัญประกอบด้วย:
    - Power-On Self-Test (POST)
    - Hardware Initialization
    - ตรวจสอบและเลือก Boot Device
    - โหลด Boot Sector
    - จัดเตรียม BIOS Services
    - ส่งต่อการทำงานให้ Bootloader

---

### POST — Power-On Self-Test

- เป็นขั้นตอนตรวจสอบความพร้อมเบื้องต้นของ Hardware

| Component | Example |
|---|---|
| CPU | Processor Initialization |
| RAM | Memory Detection |
| Keyboard | Keyboard Initialization |
| Video Adapter | Display Initialization |
| Storage | Storage Device Detection |

---

### BIOS vs. UEFI

| Property | Legacy BIOS | UEFI |
|---|---|---|
| Bootloader Environment | 16-bit Real Mode โดยทั่วไป | ขึ้นอยู่กับ Platform เช่น x86-64 |
| Boot Entry | Boot Sector | EFI Executable |
| Partitioning ที่พบบ่อย | MBR | GPT |
| Hardware Services | BIOS Interrupts | UEFI Protocols and Services |
| Secure Boot | ไม่มีมาตรฐาน UEFI Secure Boot | รองรับ |

---

### 4. Disk Organization

- ก่อนเข้าสู่ Bootloader นักศึกษาต้องเข้าใจความแตกต่างระหว่างการจัดเก็บข้อมูลใน Disk และ RAM

#### Disk vs. Main Memory

| Property | Disk | RAM |
|---|---|---|
| Storage | Non-volatile | Volatile |
| Addressing | Logical Blocks / Sectors | Byte Addressing |
| Access | ผ่านอุปกรณ์และ Controller | CPU เข้าถึงผ่านระบบ Memory |
| ตัวอย่างตำแหน่ง | Sector 2 | `0x8000` |

---

### Floppy Disk Image

| Property | Value |
|---|---:|
| Disk Size | 1.44 MB ตามชื่อมาตรฐาน Floppy |
| Bytes per Sector | 512 |
| Cylinders | 80 |
| Heads | 2 |
| Sectors per Track | 18 |
| Total Sectors | 2,880 |


$$
\begin{aligned}
80\times2\times18&=2880 \\
2880\times512&=1,474,560\ Bytes
\end{aligned}
$$

---

![](floppy_disk.png)

---

![](disk_geometry.png)

---

### Sector Layout

| Sector (CHS) | LBA | File Offset | Size |
|---:|---:|---|---:|
| 1 | 0 | `0x0000 – 0x01FF` | 512 Bytes |
| 2 | 1 | `0x0200 – 0x03FF` | 512 Bytes |
| 3 | 2 | `0x0400 – 0x05FF` | 512 Bytes |
| 4 | 3 | `0x0600 – 0x07FF` | 512 Bytes |
| 5 | 4 | `0x0800 – 0x09FF` | 512 Bytes |

::: {.aside}
ให้สังเกตว่า Sector Number ในระบบ CHS เริ่มต้นที่ 1 ส่วน LBA เริ่มต้นที่ 0
:::

---

### 5. CHS and LBA Addressing

#### 5.1 Cylinder-Head-Sector (CHS)
เป็นวิธีระบุตำแหน่งข้อมูลบน Disk ด้วยองค์ประกอบสามส่วน

| Component | Description |
|---|---|
| Cylinder | หมายเลข Cylinder |
| Head | หมายเลขหัวอ่าน |
| Sector | หมายเลข Sector ภายใน Track |

- ตัวอย่าง (Sector แรกของ Disk)

```
Cylinder = 0
Head     = 0
Sector   = 1
```

---

### 5.2 Logical Block Addressing (LBA)

- เป็นการกำหนดหมายเลขให้แต่ละ Logical Block เรียงลำดับตั้งแต่ 0

| CHS | LBA |
|---|---:|
| 0, 0, 1 | 0 |
| 0, 0, 2 | 1 |
| 0, 0, 3 | 2 |
| 0, 0, 18 | 17 |
| 0, 1, 1 | 18 |
| 1, 0, 1 | 36 |

::: {.notes}
ตัวอย่างนี้ใช้ Geometry ของ Floppy Disk 1.44 MB (เราจะใช้ CHS ผ่าน INT 0x13 เพื่อให้เห็นการทำงานได้ง่ายก่อน)
:::

---

### 6. Boot Sector

- Boot Sector คือ Sector ที่ใช้เก็บโปรแกรมเริ่มต้นสำหรับกระบวนการ Boot
- BIOS จะโหลด Sector แรก ขนาด 512 Bytes จาก Floppy Disk เข้ามาทาง Physical Address

:::{.notes}

ในตัวอย่างของเรา BIOS จะโหลด Sector แรก ขนาด 512 Bytes จาก Floppy Disk เข้ามาทาง Physical Address
:::

---

### Boot Sector Structure

| File Offset | Memory Address | Size | Description |
|---|---|---:|---|
| `0000 – 01FD` | `7C00 – 7DFD` | 510 Bytes | Boot Code, Data, Padding |
| `01FE` | `7DFE` | 1 Byte | 55 |
| `01FF` | `7DFF` | 1 Byte | AA |


---

### Boot Sector Structure (cont.)

- File Offset (อยู่บน Disk / ในไฟล์): คือตำแหน่งที่ข้อมูลวางอยู่จริงในไฟล์ boot.bin ขนาด 512 ไบต์
    - ไบต์แรกสุดของไฟล์อยู่ที่ Offset 0x0000 (0)
    - ไบต์ที่ 511 อยู่ที่ Offset 0x01FE (510) → เก็บค่า 55
    - ไบต์ที่ 512 (ไบต์สุดท้าย) อยู่ที่ Offset 0x01FF (511) → เก็บค่า AA

- Memory Address (อยู่ใน RAM หลัง BIOS โหลดแล้ว): คือตำแหน่งที่ข้อมูลชุดเดียวกันนั้นไปวางอยู่จริงใน RAM หลังจาก BIOS คัดลอกทั้ง 512 ไบต์ไปวางเริ่มที่ `0x7C00`

---

### Boot Sector Structure (cont.)

- ดังนั้นความสัมพันธ์ในตารางนี้จึงเป็นสมการง่ายๆ คือ:

$$\text{Memory Address} = 0\text{x}7\text{C}00 + \text{File Offset}$$

- 0x7C00 + 0x0000 = 0x7C00

- 0x7C00 + 0x01FE = 0x7DFE (55)

- 0x7C00 + 0x01FF = 0x7DFF (AA)

---

### Boot Signature

- เมื่อ BIOS ตรวจสอบ Boot Signature ตามรูปแบบนี้แล้วจึงสามารถเลือกส่งต่อการทำงานให้ Boot Sector ได้

- Boot Signature เป็นเครื่องหมายบ่งชี้รูปแบบเบื้องต้น ไม่ได้รับรองความถูกต้องหรือความปลอดภัยของโปรแกรมทั้งหมด

```asm
dw 0xAA55
```

| Address | Data |
|---|---|
| `0x7DFE` | 55 |
| `0x7DFF` | AA |


:::{.notes}

bootloader/minimal_boot.asm

```asm
bits 16
org 0x7C00

start:

    cli

    xor ax, ax
    mov ss, ax
    mov sp, 0x7C00
    mov ds, ax

    sti

    mov ah, 0x0E
    mov al, 'H'
    mov bh, 0

    int 0x10

    mov ah, 0x0E
    mov al, 'I'
    mov bh, 0

    int 0x10

stop:

    cli
    hlt
    jmp stop

times 510-($-$$) db 0

dw 0xAA55
```

- compile to binary

```bash
nasm -f bin 01_minimal_boot.asm -o boot.bin
```

- check size

```bash
wc -c boot.bin
```

- output

```bash
512 boot.bin
```

- truncate disk image

```bash
truncate -s 1440K disk.img
```

- รันบน QEMU ที่รองรับ curses

```bash
qemu-system-i386 \
    -drive file=disk.img,format=raw,if=floppy \
    -boot a \
    -display curses
```

:::

---

### ทำไมจึงกลับมาใช้ ORG?

| หัวข้อ | ตัวอย่างก่อนหน้า | ตัวอย่างปัจจุบัน |
| :--- | :--- | :--- |
| **เครื่องมือ** | `NASM` → `Linker` → `objcopy` | `NASM (-f bin)` ขั้นตอนเดียว |
| **ข้อมูล Debug** | เก็บไว้ในไฟล์ ELF (Debug ใน VS Code ได้) | ไม่มี (สร้าง Raw Binary ตรง ๆ) |
| **ผู้กำหนด Address** | **Linker** (ผ่าน Linker Script) | คำสั่ง `org 0x7C00` ในไฟล์ Assembly |

---

### โครงสร้างการทำงานของตัวอย่างก่อนหน้า

- ตัวอย่างก่อนหน้ามีเครื่องมือหหลายขั้นตอนเพื่อให้ Debug Source Code ผ่าน VS Code ได้

`NASM (-f elf32)` → `Object File` → `Linker` → `ELF + Debug Information` → `objcopy` → `Raw Binary`

* **จุดสำคัญ:** ตัว **Linker** (ผ่าน Linker Script) ทำหน้าที่คำนวณและกำหนดตำแหน่งหน่วยความจำ (Address) ให้กับโค้ด

---

### ตัวอย่างปัจจุบันใช้ Raw Binary โดยตรง

- ในตัวอย่างปัจจุบันจะตัดขั้นตอน `Linker` และ `objcopy` ออก แล้วใช้คำสั่งเดียวเพื่อสร้างไฟล์ Binary ตรง ๆ

```bash
nasm -f bin stage1.asm -o stage1.bin
```

---

### ทำไมต้องใช้ org 0x7C00

```asm
org 0x7C00
```

- เมื่อไม่มี Linker Script มาช่วยคำนวณ Address ให้แล้ว เราจึงต้องระบุตำแหน่งหน่วยความจำให้ NASM ทราบเองโดยตรงว่าโค้ดชุดนี้จะถูกโหลดไปวางที่ตำแหน่ง 0x7C00

---

### Linker Script

- `Linker Script` คือการทำหน้าที่เป็น "แผนที่หน่วยความจำ" ให้กับตัว `Linker (ld)`
- `ld` จะนำตำแหน่งเริ่มต้น (0x7C00) ไปคำนวณรวมกับขนาดของแต่ละ Section และ Offset ของแต่ละ Label เพื่อกำหนด Address จริงลงในไฟล์ `elf` ใหม่ (ซึ่งเก็บ Debug Info ไว้ใช้กับ VS Code ด้วย)

```ld
SECTIONS {
    . = 0x7C00;          /* ตั้งจุดเริ่มต้นให้เหมือน org 0x7C00 */

    .text : { *(.text) } /* วางโค้ดคำสั่งทั้งหมดเริ่มที่ 0x7C00 */
    .data : { *(.data) } /* วางข้อมูลต่อท้ายจาก .text ทันที */
}
```

---

### objcopy

```bash
objcopy -O binary build/lab.elf build/boot.bin
```

- ตัว objcopy จะเข้าไปตัด ELF Header, ตาราง Symbol และ Debug Info ทิ้งทั้งหมด แล้วคัดลอกเฉพาะเนื้อข้อมูล (เช่น .text, .data) ออกมาเรียงต่อกันเป็นไฟล์ boot.bin ครับ
- เพราะว่า `QEMU / GDB` จะอาศัย Debug Information ใน `elf` ไฟล์ เพื่อแสดงผลทีละบรรทัดได้
- ส่วน `BIOS / Bootloader` จะต้องการแค่ machine code ที่มีขนาด 512 bytes เพียงอย่างเดียว

---

### NASM Directives

#### bits

```asm
bits 16
```

- กำหนด Default Operand Size และ Address Size ที่ NASM ใช้สร้าง Machine Code คำสั่งนี้ไม่ได้เปลี่ยน CPU Mode ขณะทำงาน

#### org

```asm
org 0x7C00
```

- กำหนด Origin ที่ NASM ใช้คำนวณตำแหน่ง Label ใน Raw Binary

---

#### DB and DW

```asm
db 0x41
dw 0x1234
```

| Directive | Size |
|---|---:|
| DB | 1 Byte |
| DW | 2 Bytes |
| DD | 4 Bytes |
| DQ | 8 Bytes |

---

#### Special Symbols

| Symbol | Meaning |
|---|---|
| `$` | ตำแหน่งเริ่มต้นของบรรทัดปัจจุบัน |
| `$$` | ตำแหน่งเริ่มต้นของ Section |
| `$-$$` | จำนวน Bytes จากจุดเริ่มต้น Section จนถึงตำแหน่งปัจจุบัน |

---

#### Times

```asm
times 510-($-$$) db 0
```

สมมติว่าโปรแกรมมี Code และ Data รวมกัน 100 Bytes ตัว NASM จะเพิ่มค่า 0x00 อีก 410 Bytes

$$510-100=410$$

| Component | Size |
|---|---:|
| Code and Data | 100 Bytes |
| Padding | 410 Bytes |
| Boot Signature | 2 Bytes |
| Total | 512 Bytes |

---

- หาก Code และ Data มีขนาดเกิน 510 Bytes จะพบ Error ลักษณะนี้

```bash
TIMES value ... is negative
```

ซึ่งนำมาสู่ปัญหาสำคัญของ Bootloader คือ ถ้าโปรแกรมของเรามีขนาด 10 KB, 100 KB หรือ Kernel มีขนาดหลาย MB แต่ BIOS โหลดโปรแกรมเริ่มต้นมาเพียง 512 Bytes เราจะทำอย่างไร?

---

#### Two-Stage Bootloader

แนวทางหนึ่งคือแบ่ง Bootloader ออกเป็นหลาย Stage

- Stage 1
    - มีขนาดจำกัดอยู่ใน Boot Sector
    - เตรียม Register และ Stack
    - เรียก BIOS Disk Services
    - โหลด Stage 2 เข้าสู่ Memory
    - ส่งต่อการทำงานให้ Stage 2

---

Stage 2
- สามารถออกแบบให้มีขนาดใหญ่ขึ้นได้
    - เตรียม Environment เพิ่มเติม
    - ตรวจสอบ Hardware
    - โหลด Kernel
    - เปลี่ยน CPU Mode เมื่อจำเป็น
    - ส่งต่อการทำงานให้ Kernel

---

![](two_stage_bootloader.png)

---

### Memory Layout

| Physical Address | Usage |
|---|---|
| `0x0000 – 0x03FF` | IVT |
| `0x0400 – 0x04FF` | BIOS Data Area |
| `0x0500 – 0x7BFF` | RAM และพื้นที่ Stack ที่ใช้ใน Lab |
| `0x7C00 – 0x7DFF` | Stage 1 |
| `0x7E00 – 0x7FFF` | เผื่อ buffer |
| `0x8000 – 0x81FF` | Stage 2 |

- ในทางปฏิบัติจริงของ OS/Bootloader มักจะนิยมโหลดโค้ดส่วนถัดไปไว้ที่ตำแหน่งที่หารด้วย 0x1000 (4 KB) หรือ 0x8000 ลงตัว เช่น 0x8000, 0x9000, หรือ 0x10000 (1 MB/64 KB boundary) เพื่อความเป็นระเบียบของ Memory Map ครับ

---

### BIOS Disk Services — INT 0x13

- เราจะใช้ AH = 0x02

| AH | Function |
|---|---|
| `0x00` | Reset Disk System |
| `0x01` | Get Disk Status |
| `0x02` | Read Sectors |
| `0x03` | Write Sectors |
| `0x08` | Get Drive Parameters |
| `0x42` | Extended Read |

---

### Read Sector Parameters

- สำหรับ Cylinder 0 สามารถกำหนด CL เป็นหมายเลข Sector ได้โดยตรง

| Register | Description |
|---|---|
| AH | Function Number = 02 |
| AL | จำนวน Sector ที่ต้องการอ่าน |
| CH | Cylinder ส่วน 8 bits ล่าง |
| CL | Sector Number และบิตบนของ Cylinder |
| DH | Head Number |
| DL | Drive Number |
| ES:BX | Destination Buffer ใน RAM |

---

### Drive Number

- BIOS จะส่งหมายเลขของ Boot Drive มาทาง DL

| DL | Device |
|---|---|
| `0x00` | First Floppy Disk |
| `0x01` | Second Floppy Disk |
| `0x80` | First Hard Disk |
| `0x81` | Second Hard Disk |

:::{.notes}

จุดสำคัญที่ต้องปรับจาก boot.asm เดิม
ใน Template ที่เราใช้มาตั้งแต่ Lab 1 มีคำสั่ง

```asm
xor dx, dx
```

เมื่อเขียน Bootloader จริง คำสั่งนี้จะทำให้หมายเลข Boot Drive ที่ BIOS ส่งมาใน DL หายไป

เราจึงควรเก็บค่าไว้ก่อน

```asm
mov [boot_drive], dl
```

และเตรียมพื้นที่ข้อมูล

```asm
boot_drive:
    db 0
```

นี่เป็นตัวอย่างที่ดีมากสำหรับอธิบายว่า Register บางตัวอาจมีข้อมูลสำคัญที่ได้รับจากระบบก่อนหน้า
:::

---

### Example 2 — Reading Sector 2

สมมติว่าเราต้องการอ่านข้อมูลจาก Sector 2 จำนวน 1 Sector เข้ามายัง Physical Address `0x8000`

::::{.columns}

:::{.column}

```asm
xor ax, ax
mov es, ax

mov bx, 0x8000

mov ah, 0x02
mov al, 1
```
:::

:::{.column}
```asm

mov ch, 0
mov cl, 2
mov dh, 0

mov dl, [boot_drive]

int 0x13

jc disk_error
```
:::
::::

---

### Step 1 — Destination Address

```asm
mov es, ax
mov bx, 0x8000
```

เมื่อ AX มีค่าเป็นศูนย์

$$
\begin{aligned}
ES:BX&=0000:8000 \\
Physical\ Address&=(0x0000\times16)+0x8000 \\
&=\boxed{0x8000}
\end{aligned}
$$

---

### Step 2 — Select Disk Function

```asm
mov ah, 0x02
mov al, 1
```

กำหนดให้อ่านข้อมูล 1 Sector


$$1\times512=512\ Bytes$$

---

### Step 3 — Select Sector

```asm
mov ch, 0
mov cl, 2
mov dh, 0
```

| Parameter | Value |
|---|---:|
| Cylinder | 0 |
| Head | 0 |
| Sector | 2 |

---

### Step 4 — Invoke BIOS

```asm
int 0x13
```

BIOS จะดำเนินการอ่านข้อมูลและจัดเก็บลง RAM

---

### Step 5 — Error Checking

```asm
jc disk_error
```

| Carry Flag | Result |
|---|---|
| CF = 0 | Read Successful |
| CF = 1 | Read Failed |

---

### Step 5 — Error Checking (cont.)

- ถ้าสำเร็จ (CF = 0) → AH มักจะเป็น 0x00
- ถ้าล้มเหลว (CF = 1) → AH จะเป็นรหัสที่บอกว่าผิดพลาดจากอะไร เช่น:
    - 0x01 = คำสั่งไม่ถูกต้อง / Parameter ผิด
    - 0x04 = หา Sector ที่ระบุไม่เจอ
    - 0x0C = Media / Format ไม่ตรงกัน
    - 0x80 = ดิสก์ไม่พร้อมทำงาน (Timeout)

---

### Implementing Stage 1 Bootloader

:::{.notes}

```asm
bits 16
org 0x7C00

    jmp 0x0000:start

start:
    cli

    xor ax, ax

    mov ss, ax
    mov sp, 0x7C00

    mov ds, ax
    mov es, ax

    mov [drive], dl

    cld
    sti

    mov si, loading
    call puts

    ; Destination buffer

    xor ax, ax
    mov es, ax
    mov bx, 0x8000

    ; Read sector 2

    mov ah, 0x02
    mov al, 1

    mov ch, 0
    mov cl, 2
    mov dh, 0

    mov dl, [drive]

    int 0x13
    jc read_error

    ; Check Stage 2 marker

    cmp word [0x8002], 0x3253
    jne bad_stage

    ; Transfer control

    mov dl, [drive]

    jmp 0x0000:0x8000

read_error:
    mov si, failed
    jmp report

bad_stage:
    mov si, missing

report:
    call puts
    cli

.halt:
    hlt
    jmp .halt

%include "puts.inc"

drive:
    db 0

loading:
    db 'Stage 1 - reading sector 2', 13, 10, 0

failed:
    db 'Disk read error', 13, 10, 0

missing:
    db 'Stage 2 marker missing', 13, 10, 0

times 510-($-$$) db 0
dw 0xAA55
```

:::


![](stage1_bootloader.png){width="40%"}

---

### Verifying Stage 2

```asm
jmp short start

db 'S2'

start:
```

- NASM จะสร้าง Machine Code และ Data ดังนี้

| Address | Data | Description |
|---|---|---|
| 8000 | EB | Short JMP |
| 8001 | 02 | Skip 2 Bytes |
| 8002 | 53 | ASCII 'S' |
| 8003 | 32 | ASCII '2' |
| 8004 | ... | First Instruction of start |

---


::: {.notes}

ทำไมต้องตรวจสอบอีกครั้ง ทั้งที่ CF = 0?

- เพราะ BIOS อาจอ่าน Sector ได้สำเร็จ แต่ข้อมูลภายใน Sector นั้นอาจเป็นศูนย์ทั้งหมดหรือเป็นข้อมูลอื่น

- Marker S2 เป็นรูปแบบที่ผมกำหนดสำหรับ Lab นี้เพื่อสาธิตการตรวจสอบเบื้องต้นเท่านั้น

:::

- เมื่ออ่านข้อมูลแบบ Word ที่ `0x8002` ตาม Little Endian

$$Memory16[0x8002]=0x3253$$

```asm
cmp word [0x8002], 0x3253

jne bad_stage
```

| Disk Read | Marker | Result |
|---|---|---|
| Failed | — | Disk Read Error |
| Successful | Invalid | Stage 2 Missing |
| Successful | Valid | Execute Stage 2 |

---

### Display Procedure

:::{.notes}

```asm
puts:

    cld

.next:

    lodsb

    test al, al
    jz .done

    out 0xE9, al

    mov ah, 0x0E
    mov bx, 0x0007

    int 0x10

    jmp .next

.done:

    ret
```
:::

| Instruction | Description |
|---|---|
| `cld` | กำหนดให้ SI เพิ่มขึ้นหลัง LODSB |
| `lodsb` | อ่านข้อมูลจาก DS:SI มาเก็บใน AL |
| `test al, al` | ตรวจสอบค่า AL |
| `jz .done` | หยุดเมื่อพบ Null Terminator |
| `out 0xE9, al` | ส่งข้อมูลไปยัง QEMU Debug Console |
| `int 0x10` | แสดงตัวอักษรผ่าน BIOS Video Services |
| `ret` | กลับไปยัง Caller |

::: {.notes}

- Debugging the Bootloader

- Terminal 1

```bash
make debug
```

- Terminal 2

```bash
gdb -q
```

- จากนั้น

```bash
target remote 127.0.0.1:1235
```

- ตั้ง Breakpoint สองตำแหน่ง

```bash
hbreak *0x7C00
hbreak *0x8000
```

```bash
continue
```

- Breakpoint 1 — Before Stage 1
- ตรวจสอบ Boot Signature

```bash
x/2xb 0x7DFE
```

- จะได้

```
0x7dfe: 0x55 0xaa
```
- ตรวจสอบ Memory ที่จะใช้เก็บ Stage 2

```bash
x/4xb 0x8000
```

- ให้นักศึกษาจดบันทึกข้อมูลเดิมไว้
- จากนั้น

```bash
continue
```

- Breakpoint 2 — Before Stage 2

```bash
x/4xb 0x8000
```

- ควรพบ

```
0x8000: 0xeb 0x02 0x53 0x32
```

- ตรวจสอบ Register

```
info registers cs eip
```

- ค่าที่คาดหวัง

```
CS = 0x0000
IP = 0x8000
```


:::

---

## From Real Mode to Protected Mode

---

### 1. Limitations of Real Mode

- CPU ใน Real Mode สามารถเขียนข้อมูลลงตำแหน่งไหนก็ได้ เช่น Interrupt Vector Table

```asm
xor ax, ax
mov ds, ax

mov word [0x0000], 0x1234
```

- หรือเขียนทับ Bootloader ได้เมื่อ `DS = 0`

```asm
mov word [0x7C00], 0x1234
```

---

### 1. Limitations of Real Mode (cont.)

| Property | Real Mode |
|---|---|
| Default Operand Size | 16 bits |
| Default Address Size | 16 bits |
| Segment Size | 64 KiB |
| Conventional Address Space | ประมาณ 1 MiB |
| Memory Protection ระหว่างโปรแกรม | ไม่มี |
| Privilege Levels | ไม่มีการบังคับแยกสิทธิ์แบบ Protected Mode |
| Paging | ไม่รองรับ |
| Direct Hardware Access | สามารถเข้าถึงได้ |

---

### 2. CPU Operating Modes

| Property | Real Mode | 32-bit Protected Mode | 64-bit Mode |
|---|---|---|---|
| Typical Registers | AX, BX | EAX, EBX | RAX, RBX |
| Default Address Size | 16 bits | 32 bits | 64 bits |
| Linear Address Space | ประมาณ 1 MiB ตามรูปแบบปกติ | 4 GiB | ขึ้นอยู่กับ CPU |
| Memory Protection | ไม่มี | รองรับ | รองรับ |
| Privilege Levels | ไม่มี | รองรับ | รองรับ |
| Paging | ไม่มี | Optional | Required |
| Legacy BIOS Interrupt โดยตรง | ได้ | โดยทั่วไปไม่ได้ | โดยทั่วไปไม่ได้ |

---

![](x86_boot_sequence.png)

---

### 3. From 16-bit Registers to 32-bit Registers

::: {.notes}
ตัวอักษร E มาจาก Extended
:::

| 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|
| EAX | AX | AH | AL |
| EBX | BX | BH | BL |
| ECX | CX | CH | CL |
| EDX | DX | DH | DL |
| ESI | SI | — | — |

---

### 3. From 16-bit Registers to 32-bit Registers (cont.)

::: {.notes}
ตัวอักษร E มาจาก Extended
:::

| 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|
| EDI | DI | — | — |
| EBP | BP | — | — |
| ESP | SP | — | — |
| EIP | IP | — | — |
| EFLAGS | FLAGS | — | — |

---

### Example 1 - Extended Registers

```asm
mov eax, 0x12345678
```

| Bits 31–24 | Bits 23–16 | Bits 15–8 | Bits 7–0 |
|---|---|---|---|
| 12 | 34 | 56 | 78 |
| | | AH | AL |


:::{.notes}

```asm
mov eax, 0x12345678

mov ax, 0xABCD

mov ah, 0x11

mov al, 0x22

nop
```

| Instruction | EAX | AX | AH | AL |
|---|---|---|---|---|
| `mov eax, 0x12345678` | 12345678 | 5678 | 56 | 78 |
| `mov ax, 0xABCD` | 1234ABCD | ABCD | AB | CD |
| `mov ah, 0x11` | 123411CD | 11CD | 11 | CD |
| `mov al, 0x22` | 12341122 | 1122 | 11 | 22 |

**ประเด็นสำคัญ**

การใช้ EAX ได้เพียงอย่างเดียวยังไม่สามารถใช้เป็นหลักฐานว่า CPU อยู่ใน Protected Mode เพราะ CPU ตั้งแต่ 80386 สามารถใช้ Operand ขนาด 32 bits ใน Real Mode ได้เช่นกัน

เราต้องตรวจสอบ CR0 และสถานะของ Code Segment ประกอบกัน

:::

---

### 4. What Is Protected Mode?

- Protected Mode เป็นรูปแบบการทำงานที่เปิดโอกาสให้ Operating System ใช้กลไกของ CPU เพื่อควบคุมการเข้าถึง Memory และทรัพยากรของระบบ

- คุณสมบัติสำคัญประกอบด้วย
    - Memory Protection
    - Privilege Levels
    - Segment Descriptor
    - การรองรับ 32-bit Addressing
    - Paging
    - การควบคุม Privileged Instructions

---

### 4.1 Privilege Levels

- x86 กำหนดระดับสิทธิ์ไว้ 4 ระดับ

| Ring | Privilege | Typical Usage |
|---|---|---|
| Ring 0 | Highest | Kernel |
| Ring 1 | Intermediate | ใช้งานตามการออกแบบระบบ |
| Ring 2 | Intermediate | ใช้งานตามการออกแบบระบบ |
| Ring 3 | Lowest | User Applications |

---

### ทำไมระบบปฏิบัติการสมัยใหม่ถึงใช้แค่ Ring 0 และ Ring 3?

![](x86_protection_ring.png)

---

### ความตั้งใจเดิมของสถาปัตยกรรม x86

- CPU ตระกูล x86 ออกแบบฟิลด์ระดับสิทธิ์ (`CPL`, `DPL`, `RPL`) ไว้ขนาด **2 บิต** ทำให้รองรับได้ **4 ระดับ (0–3)**

| ระดับ (Ring) | แนวคิดการออกแบบดั้งเดิม | การใช้งานใน OS สมัยใหม่ |
| :--- | :--- | :--- |
| **Ring 0** | Kernel (สิทธิ์สูงสุด) | **ใช้งาน** (Kernel, Drivers) |
| **Ring 1** | Device Drivers / System Services | *ไม่ได้ใช้งาน* |
| **Ring 2** | I/O Libraries / Privileged Utilities | *ไม่ได้ใช้งาน* |
| **Ring 3** | User Applications (สิทธิ์ต่ำสุด) | **ใช้งาน** (User Programs) |

::: {.notes}

- DPL (Descriptor Privilege Level): มีปรากฏอยู่ใน หัวข้อ 6.1 (Segment Descriptor) ในตารางคำอธิบายฟิลด์ขนาด 64 บิต โดยเขียนไว้ว่า DPL | Descriptor Privilege Level

- RPL (Requested Privilege Level): มีปรากฏอยู่ใน หัวข้อ 8 (Segment Selector) (Bits 1–0) และนำไปใช้คำนวณจริงใน Exercise 1 — Segment Selector Calculation (Selector = (Index << 3) | RPL)


- CPL คือระดับสิทธิ์ของโค้ดที่ CPU กำลังทำงานอยู่ ณ ปัจจุบัน (เก็บอยู่ใน 2 บิตล่างสุดของรีจิสเตอร์ CS)

:::

---

### ทำไม Ring 1 และ 2 ถึงไม่ถูกใช้งาน?

1. **ความเข้ากันได้ข้ามสถาปัตยกรรม (Portability)**
   - CPU อื่น ๆ (เช่น ARM, RISC-V, MIPS) มักมีเพียง 2 โหมดหลัก คือ *Supervisor* และ *User*
   - OS จึงออกแบบบนโมเดล 2 ระดับ เพื่อให้พอร์ตโค้ดข้ามฮาร์ดแวร์ได้ง่าย
2. **ประสิทธิภาพ (Performance Overhead)**
   - การสลับข้าม Ring มีต้นทุนเรื่องเวลา และไดรเวอร์ส่วนใหญ่ต้องการเข้าถึงฮาร์ดแวร์โดยตรง
   - การรวมไว้ที่ Ring 0 จึงทำงานเร็วและซับซ้อนน้อยกว่า
3. **ข้อจำกัดของ Paging (บิต `U/S`)**
   - Page Table Entry ใช้บิต `U/S` (*User/Supervisor*) แยกสิทธิ์ได้แค่ 2 กลุ่มเท่านั้น

---

### Ring support in Linux

![](linux_ring_0_3.png){width="70%"}

---

### คำสั่งที่ใช้ได้ในแต่ละ Ring

| Instruction | Ring 0 | Ring 3 ในระบบทั่วไป |
|---|:---:|:---:|
| MOV AX, BX | ✅ | ✅ |
| ADD AX, BX | ✅ | ✅ |
| CALL | ✅ | ✅ |
| CLI | ✅ | ❌ |
| HLT | ✅ | ❌ |
| MOV CR0, EAX | ✅ | ❌ |
| LGDT | ✅ | ❌ |
| OUT | ✅ | ขึ้นอยู่กับสิทธิ์ I/O |

::: {.notes}
หากโปรแกรมพยายาม Execute คำสั่งที่ไม่มีสิทธิ์ CPU สามารถสร้าง Exception เช่น General Protection Fault (#GP)
:::

---

### 5. Segmentation in Protected Mode

#### 5.1 Real Mode

```asm
mov ax, 0x1000
mov ds, ax
```

Segment Base คำนวณได้จาก

$$Segment\ Base=0x1000\times16$$

---

### 5.2 Protected Mode

```asm
mov ax, 0x10
mov ds, ax
```

- ค่า 0x10 ในกรณีนี้เรียกว่า Segment Selector

- CPU จะนำ Selector ไปค้นหา Segment Descriptor ที่เกี่ยวข้อง เพื่อรับข้อมูลต่อไปนี้
    - Segment Base
    - Segment Limit
    - Access Rights
    - Privilege Level
    - Segment Type

::: {.notes}
Protected Mode: เลิกคูณ 16 แล้ว! CPU จะมองตัวเลขใน DS เป็น เลขดัชนี (Segment Selector) เพื่อไปเปิดตาราง GDT แทน

mov ds, 0x10 → CPU ไม่ได้ เอา 0x10 × 16 = 0x100

แต่เอา 0x10 ไปเปิด GDT ลำดับที่ 2 เพื่อไปอ่านว่า Segment Base, Limit และสิทธิ์การเข้าถึง (Access Rights) ของ Segment นั้นคืออะไร
:::

---

### 5.2 Protected Mode (cont.)

![](segment_protected_mode.png)

:::{.notes}

- CPU จะโหลดและเก็บรายละเอียด Descriptor ไว้ในส่วนภายในของ Segment Register เมื่อโหลด Selector จึงไม่จำเป็นต้องอ่าน GDT ใหม่ทุกครั้งที่เข้าถึงข้อมูล

- ในเชิงเทคนิคตัวรีจิสเตอร์ DS จะมี 2 ส่วนอยู่ด้วยกัน:
    - ส่วนที่เรามองเห็น (Visible): เก็บตัวเลข 0x10 (Segment Selector)
    - ส่วนที่ซ่อนอยู่ข้างใน (Hidden / Cache): เก็บรายละเอียดที่ไปดึงมาจากตาราง GDT (Base, Limit, Access Rights)

- เปรียบเทียบ Segmentation

| Property | Real Mode | Protected Mode |
|---|---|---|
| Segment Register เก็บ | Segment Value | Segment Selector |
| Base Address | Segment × 16 | จาก Descriptor |
| Segment Limit ปกติ | 64 KiB | กำหนดผ่าน Descriptor |
| Access Rights | ไม่มีการกำหนดแบบ Descriptor | กำหนดได้ |
| Address Calculation | Segment × 16 + Offset | Descriptor Base + Offset |

- ใน Protected Mode การคำนวณนี้ให้ Linear Address และหากเปิด Paging จะมีขั้นตอนแปลง Linear Address ไปเป็น Physical Address เพิ่มเติม

:::

---

### 6. Global Descriptor Table (GDT)

- GDT เป็นตารางที่จัดเก็บรายละเอียดของ Segment ที่ CPU สามารถเลือกใช้งานได้

| Index | Selector | Descriptor | Base | Effective Limit |
|---:|---|---|---|---|
| 0 | `0x00` | Null Descriptor | — | — |
| 1 | `0x08` | Code Segment | 00000000 | FFFFFFFF |
| 2 | `0x10` | Data Segment | 00000000 | FFFFFFFF |

---

### 6. Global Descriptor Table (GDT) (cont.)

แต่ละ Descriptor มีขนาด 8 Bytes
$$GDT\ Size=3\times8=24\ Bytes$$

::: {.notes}

- แล้วทำไมต้องมีคำว่า "Effective"? (ทำไมไม่เรียก Limit เฉย ๆ)

เพราะในตัว Descriptor ขนาด 64 บิต (0x00CF9A000000FFFF) มันมีที่เก็บตัวเลข Limit อยู่แค่ 20 bits (ใส่ค่าได้สูงสุดแค่ 0xFFFFF หรือ 1 MB) ไม่สามารถยัดตัวเลข 0xFFFFFFFF (32 bits) ลงไปตรง ๆ ได้ครับ

Intel เลยแก้ปัญหาด้วยการใส่สวิตช์ที่ชื่อว่า Granularity Bit (G) เข้ามา:

- ถ้า G = 0: ตัวเลข 20 บิตนั้นมีหน่วยเป็น Byte (ได้สูงสุด 1 MB)
- ถ้า G = 1: ตัวเลข 20 บิตนั้นจะมีหน่วยเป็น ก้อนละ 4 KiB (4,096 Bytes) แทน

$$\text{Effective Limit} = (\text{0xFFFFF} + 1) \times 4096 - 1 = \mathbf{0xFFFFFFFF}\text{ (4 GiB)}$$

:::

---

### 6.1 Segment Descriptor

- Descriptor ขนาด 64 bits ประกอบด้วยข้อมูลหลายส่วน

| Field | Description |
|---|---|
| **Base** | ตำแหน่งเริ่มต้นของ Segment |
| **Limit** | ขอบเขตสูงสุดของ Segment |
| **Type** | ประเภทและสิทธิ์การเข้าถึง |
| S | System หรือ Code/Data Descriptor |

::: {.notes}
เน้นเพียง Base, Limit, Type และ DPL ก่อน
:::
---

### 6.1 Segment Descriptor (cont.)

| Field | Description |
|---|---|
| DPL | Descriptor Privilege Level |
| P | Present Bit |
| D/B | Default Operand Size หรือ Stack Address Size ตามชนิด Segment |
| G | Granularity |
| AVL | Available for use by system software |

::: {.notes}
เน้นเพียง Base, Limit, Type และ DPL ก่อน
:::
---

### Example 2 - Creating a GDT

```asm
align 8, db 0

gdt:

    dq 0x0000000000000000

    dq 0x00CF9A000000FFFF

    dq 0x00CF92000000FFFF

gdt_end:
```

---

### Null Descriptor

- Entry แรกของ GDT สงวนไว้สำหรับ Null Selector

```asm
dq 0x0000000000000000
```


---

### Code Segment Descriptor

```asm
dq 0x00CF9A000000FFFF
```

| ตำแหน่งไบต์ (Byte) | `[B7]` | `[B6 สูง]` | `[B6 ต่ำ]` | `[B5]` | `[B4]` | `[B3]` | `[B2]` | `[B1–B0]` |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **ค่า (Hex)** | `0x00` | `C` | `F` | `9A` | `00` | `00` | `00` | `FFFF` |


---

### Code Segment Descriptor (cont.)


| ชิ้นส่วน | ดึงมาจากตำแหน่งไหน | ค่าที่ได้ | ความหมาย |
| :--- | :--- | :--- | :--- |
| **Base (32 bits)** | B7 + B4 + B3 + B2 (`00` + `00` + `00` + `00`) | `0x00000000` | เริ่มที่ตำแหน่ง 0 |
| **Limit (20 bits)** | B6 ต่ำ + B1–B0 (`F` + `FFFF`) | `0xFFFFF` | เมื่อรวมกับ G=1 จะขยายเป็น `0xFFFFFFFF` (4 GiB) |

---

### Code Segment Descriptor (cont.)

| ชิ้นส่วน | ดึงมาจากตำแหน่งไหน | ค่าที่ได้ | ความหมาย |
| :--- | :--- | :--- | :--- |
| **Flags (4 bits)** | B6 สูง (`C` = `1100` ในฐานสอง) | `G=1, D/B=1, L=0, AVL=0` | `G=1` (คูณ 4 KiB), `D/B=1` (32-bit mode) |
| **Access Byte (8 bits)** | B5 (`9A` = `1001 1010` ในฐานสอง) | `P=1, DPL=00, S=1, Type=1010` | มีอยู่จริง, Ring 0, Descriptor Type, Code (Executable + Readable) |

---

1. S (Descriptor Type bit — บิตที่ 4 ของ Access Byte)

ตัว S เอาไว้บอกว่า Descriptor ตัวนี้เป็น "กลุ่มโค้ด/ข้อมูลทั่วไป" หรือ "กลุ่มโครงสร้างระบบ"

- S = 1: เป็น Code หรือ Data Segment (เอาไว้เก็บโค้ดโปรแกรมหรือข้อมูล/Stack ทั่วไป)

- S = 0: เป็น System Segment (เอาไว้ใช้กับกลไกภายในของ CPU เช่น TSS, LDT หรือ Call Gate)

---

2. Type = 1010 (4 บิตล่างสุดของ Access Byte)
พอ S = 1 แล้ว CPU ถึงจะมาอ่านความหมายของ Type ทั้ง 4 บิต โดยแยกทีละบิตจากซ้ายไปขวา:


| บิตใน Type | ค่าใน `1010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 3 (ซ้ายสุด)** | `1` | Executable (E) | 1 = Code Segment (รันคำสั่งได้), 0 = Data Segment |

---

| บิตใน Type | ค่าใน `1010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 2** | `0` | Conforming (C) | 0 = Non-conforming (เรียกได้เฉพาะระดับสิทธิ์เดียวกันตามปกติ) |

---

| บิตใน Type | ค่าใน `1010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 1** | `1` | Readable (R) | 1 = อ่านค่าจาก Code Segment นี้ได้ (ถ้า 0 จะรันได้อย่างเดียว อ่านไม่ได้) |

---

| บิตใน Type | ค่าใน `1010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 0 (ขวาสุด)** | `0` | Accessed (A) | CPU จะเป็นคนเปลี่ยนบิตนี้เป็น 1 เองตอนมีการเรียกใช้ Segment นี้ครั้งแรก |


---

### Code Segment Descriptor (cont.)

| Property | Value |
|---|---|
| Base (G=1) | 0x00000000 |
| Effective Limit (G=1) | 0xFFFFFFFF |
| Privilege Level (DPL) | Ring 0 |
| Executable (Type บิต 3) | Yes |
| Readable (Type บิต 1) | Yes |
| Default Operand Size (D/B) | 32 bits |
| Present (P) | Yes |

---

### Data Segment Descriptor

```asm
dq 0x00CF92000000FFFF
```

---

1. S (Descriptor Type bit — บิตที่ 4 ของ Access Byte)

ตัว S เอาไว้บอกว่า Descriptor ตัวนี้เป็น "กลุ่มโค้ด/ข้อมูลทั่วไป" หรือ "กลุ่มโครงสร้างระบบ"

- S = 1: เป็น Code หรือ Data Segment (เอาไว้เก็บโค้ดโปรแกรมหรือข้อมูล/Stack ทั่วไป)

- S = 0: เป็น System Segment (เอาไว้ใช้กับกลไกภายในของ CPU เช่น TSS, LDT หรือ Call Gate)

---

2. Type = 0010 (4 บิตล่างสุดของ Access Byte)
พอ S = 1 แล้ว CPU ถึงจะมาอ่านความหมายของ Type ทั้ง 4 บิต โดยแยกทีละบิตจากซ้ายไปขวา:


| บิตใน Type | ค่าใน `0010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 3 (ซ้ายสุด)** | `0` | Executable (E) | 1 = Code Segment (รันคำสั่งได้), 0 = Data Segment |

---

| บิตใน Type | ค่าใน `0010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 2** | `0` | Direction (DC) | 0 = Grow-up (Segment ขยายตัวขึ้นจากล่างไปบน) ส่วนถ้าเป็น 1 จะเป็น Expand-down (ขยายตัวลง มักใช้กับ Stack บางแบบ) |

---

| บิตใน Type | ค่าใน `0010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 1** | `1` | Writable (W) | 1 = เขียนข้อมูลลงใน Data Segment นี้ได้ (และอ่านได้ตามปกติ) ส่วนถ้าเป็น 0 จะ อ่านได้อย่างเดียว (Read-only)|

---

| บิตใน Type | ค่าใน `0010` | ชื่อเรียก | ความหมาย |
| :--- | :---: | :--- | :--- |
| **บิตที่ 0 (ขวาสุด)** | `0` | Accessed (A) | CPU จะเป็นคนเปลี่ยนบิตนี้เป็น 1 เองตอนมีการเรียกใช้ Segment นี้ครั้งแรก |


---

### Data Segment Descriptor (cont.)

| Property | Value |
|---|---|
| Base | 0x00000000 |
| Effective Limit | 0xFFFFFFFF |
| Privilege Level | Ring 0 |
| Readable | Yes |
| Writable | Yes |
| Stack Address Size เมื่อใช้กับ SS | 32 bits |
| Present | Yes |

---

### ความต่างของ Code Segment กับ Data Segment ใน GDT


| คุณสมบัติ | Code Segment (`0x08` / `0x9A`) | Data Segment (`0x10` / `0x92`) |
| :--- | :---: | :---: |
| **รันเป็นคำสั่ง CPU (Execute)** | ✅ ได้ (`E = 1`) | ❌ ไม่ได้ (`E = 0`) |
| **อ่านข้อมูล (Read)** | ✅ ได้ (`R = 1`) | ✅ ได้ (เป็นค่าเริ่มต้น) |
| **เขียน/แก้ไขข้อมูล (Write)** | ❌ ไม่ได้ | ✅ ได้ (`W = 1`) |
| **ใช้กับ Segment Register ไหน** | `CS` เท่านั้น | `DS`, `ES`, `FS`, `GS`, `SS` |

---

### 7. Flat Memory Model

- ใน Real Mode เราต้องคำนวณ

$$Physical\ Address=(Segment\times16)+Offset$$

- แต่เมื่อใช้ Flat Memory Model โดยกำหนด Segment Base เป็นศูนย์

$$
\begin{gathered}
\begin{aligned}
\text{Linear Address} &= \text{Base} + \text{Offset} \\
&= 0 + \text{Offset}
\end{aligned} \\
\boxed{\text{Linear Address} = \text{Offset}}
\end{gathered}
$$

---

### 7. Flat Memory Model (cont.)

- เมื่อ Paging ยังปิดอยู่ และเงื่อนไขทาง Hardware เช่น A20 รองรับ Address ที่กำลังใช้งาน

$$Physical\ Address=Linear\ Address$$

::: {.notes}

ทำไมถึงมีเรื่อง "เปิด/ปิด A20" (A20 Gate)?

1. ยุค 8086 มี Address Bus แค่ 20 เส้น (A0–A19) อ้างอิงหน่วยความจำได้แค่ 1 MiB (0x00000–0xFFFFF)

2. ถ้าโปรแกรมคำนวณได้ 0x100000 (เกิน 1 MiB) ตัวเลข 1 ในบิตที่ 20 จะไม่มีสายให้ส่งออกไป จึงถูกตัดทิ้งและวนกลับไปที่ 0x00000 (เรียกว่า Wrap-around)

3. พอ 80286 / 80386 มีสาย Address เพิ่มขึ้นเกิน 20 เส้น บางโปรแกรมรุ่นเก่าที่อาศัยพฤติกรรมวนกลับนี้จะทำงานพัง IBM เลยใส่สวิตช์ที่เรียกว่า A20 Gate ไว้บนเมนบอร์ด โดยตั้งค่าเริ่มต้นตอนเปิดเครื่องให้ บังคับปิดสาย A20 เป็น 0 ไว้ก่อน เพื่อให้เหมือนเครื่อง 8086 รุ่นเก่า
:::

---

### Example 3 - Accessing Memory

```asm
mov eax, 0x12345678

mov [0x10000], eax

mov ebx, [0x10000]
```

---

### Example 3 - Accessing Memory (cont.)

- ภายใต้ Flat Memory Model ของเรา

| Component | Value |
|---|---|
| DS | 0x10 |
| Descriptor Base | 0x00000000 |
| Offset | 0x00010000 |
| Linear Address | 0x00010000 |
| Data | 0x12345678 |

---

### Memory Layout

| Physical Address | Byte |
|---|---|
| 0x10000 | 78 |
| 0x10001 | 56 |
| 0x10002 | 34 |
| 0x10003 | 12 |

---

### 8. Segment Selector

- ใน Protected Mode Segment Register มีขนาด 16 bits เช่นเดิม แต่ข้อมูลภายในถูกแบ่งออกเป็นสามส่วน

| Bits | Field | Description |
|---|---|---|
| 15–3 | Index | หมายเลข Descriptor |
| 2 | TI | Table Indicator |
| 1–0 | RPL | Requested Privilege Level |

---

### 8. Segment Selector (cont.)

- สำหรับ GDT
    - TI = 0 เลือก GDT
    - RPL = 0
    - Descriptor แต่ละรายการมีขนาด 8 Bytes
- ดังนั้น

$$Selector=(Index\ll3)$$

เมื่อ TI และ RPL เป็นศูนย์

---

### 8. Segment Selector (cont.)
#### Code Segment

$$
\begin{aligned}
Index&=1 \\
Selector&=1\times8 \\
&=\boxed{0x08}
\end{aligned}
$$

#### Data Segment

$$
\begin{aligned}
Index&=2 \\
Selector&=2\times8 \\
&=\boxed{0x10} \\
\end{aligned}
$$

---

### 8. Segment Selector (cont.)

| Index | Selector | Binary |
|---:|---|---|
| 0 | 0x00 | 0000 0000 0000 0000 |
| 1 | 0x08 | 0000 0000 0000 1000 |
| 2 | 0x10 | 0000 0000 0001 0000 |

```asm
mov ax, 0x10
mov ds, ax
```

---

### 9. Global Descriptor Table Register (GDTR)

เมื่อสร้าง GDT ขึ้นมาแล้ว CPU จะรู้ได้อย่างไรว่าตารางอยู่ใน Memory ตำแหน่งใด?

- CPU มี Register สำหรับเก็บข้อมูลนี้โดยเฉพาะ เรียกว่า GDTR

- ในตัวอย่างนี้ใช้โครงสร้างขนาด 6 Bytes

| Field | Size |
|---|---:|
| GDT Limit | 16 bits |
| GDT Base Address | 32 bits |

---


### Example 4 — Creating GDTR Data

```asm
gdtr:

    dw gdt_end - gdt - 1

    dd gdt
```

---

### GDT Limit

เนื่องจาก GDT ของเรามีขนาด 24 Bytes

$$
\begin {aligned}
Limit&=24-1 \\
&=23 \\
&=\boxed{0x17}
\end {aligned}
$$

:::{.notes}

ทำไมต้องลบ 1?
เพราะ Limit ระบุ Offset สุดท้ายที่อนุญาต

| Byte Index | Description |
|---|---|
| 0–7 | Null Descriptor |
| 8–15 | Code Descriptor |
| 16–23 | Data Descriptor |

ดังนั้น Byte สุดท้ายคือหมายเลข 23
:::

---

### LGDT Instruction

- คำสั่งนี้จะโหลดตำแหน่งและขอบเขตของ GDT เข้า GDTR

```asm
lgdt [gdtr]
```

---

### LGDT Instruction (cont.)

![](lgdt.png){width="40%"}

:::{.notes}
สำหรับโค้ดที่ผมเตรียมไว้ GDT อยู่ที่ Address 0x8058 ซึ่งอยู่ในช่วงที่ LGDT แบบ 16-bit สามารถโหลด Base ได้โดยตรง
:::

---

### 10. Control Register 0 (CR0)

นอกจาก General-Purpose Registers และ Segment Registers แล้ว x86 ยังมี Control Registers สำหรับควบคุมการทำงานของ CPU

| Register | Purpose |
|---|---|
| CR0 | ควบคุม Operating Mode และคุณสมบัติพื้นฐาน |
| CR2 | เก็บ Linear Address ที่เกี่ยวข้องกับ Page Fault |
| CR3 | ระบุตำแหน่งโครงสร้าง Paging |
| CR4 | ควบคุมคุณสมบัติเพิ่มเติมของ CPU |

- สนใจ CR0 เพียงตัวเดียว

::: {.notes}

ใน Lab นี้เราจะสนใจ CR0 เพียงตัวเดียว
::: 

---

### Important CR0 Bits

| Bit | Name | Description |
|---:|---|---|
| 0 | PE | Protection Enable |
| 1 | MP | Monitor Coprocessor |
| 2 | EM | Emulation |
| 3 | TS | Task Switched |
| 16 | WP | Write Protect |
| 31 | PG | Paging Enable |

---

### Protection Enable Bit

| CR0.PE | Mode |
|---:|---|
| 0 | Real Mode |
| 1 | Protected Mode ในบริบทของ Lab นี้ |

---

### Example 5 — Enabling Protected Mode

:::: {.columns}

:::{.column}

```asm
mov eax, cr0

or eax, 1

mov cr0, eax
```
:::

::: {.column}
#### Step 1 — Read CR0

อ่านค่าปัจจุบันของ CR0 มาเก็บใน EAX

```asm
mov eax, cr0
```

สมมติว่า `CR0 = 0x00000010`

:::

::::

---

### Example 5 — Enabling Protected Mode (cont.)

:::: {.columns}

:::{.column}

```asm
mov eax, cr0

or eax, 1

mov cr0, eax
```
:::

::: {.column}

#### Step 2 — Set Bit 0

```asm
or eax, 1
```

| Operation | Binary (8 bits ล่าง) |
|---|---|
| EAX | `00010000` |
| OR 1 | `00000001` |
| Result | `00010001` |

ผลลัพธ์ `EAX = 0x00000011`

:::

::::

---

### Example 5 — Enabling Protected Mode (cont.)

:::: {.columns}

:::{.column}

```asm
mov eax, cr0

or eax, 1

mov cr0, eax
```
:::

::: {.column}

#### Step 3 — Write CR0

```asm
mov cr0, eax
```

เมื่อ PE เปลี่ยนเป็น 1 CPU จะเข้าสู่ Protected Mode และเราต้องโหลด Code Segment ที่เหมาะสมต่อทันที

:::

::::

::: {.notes}

ทำไมจึงไม่เขียนแบบนี้?

```asm
mov eax, 1
mov cr0, eax
```
1. ทำไมต้องใช้ OR (ไม่ใช้ mov cr0, 1)?

รีจิสเตอร์ CR0 (Control Register 0) ขนาด 32 บิต เก็บแฟล็กควบคุม CPU ไว้หลายตัวพร้อมกัน (เช่น Caching, FPU, Paging ฯลฯ) ไม่ได้มีแค่บิตเข้า Protected Mode อย่างเดียว

- บิตที่ 0 (PE — Protection Enable): คือสวิตช์เข้า Protected Mode (0 = Real Mode, 1 = Protected Mode)

- บิตที่ 1–31: คือสวิตช์ระบบอื่น ๆ ที่ BIOS หรือฮาร์ดแวร์อาจตั้งค่าเอาไว้ก่อนหน้าแล้ว

ถ้าเราเผลอเขียน mov eax, 1 แล้วโยนกลับเข้า cr0 บิตที่ 1–31 ทั้งหมดจะถูก ล้างเป็น 0 ซึ่งอาจทำให้การตั้งค่าระบบอื่น ๆ พังได้

```
eax (ค่าเดิมจาก cr0) :  xxxx xxxx ... xxxx xxx0   (สมมติบิต 0 เป็น 0)
  ค่า 1 (0x00000001)  :  0000 0000 ... 0000 0001
  ----------------------------------------------  OR
  eax (ผลลัพธ์ใหม่)    :  xxxx xxxx ... xxxx xxx1   (บิต 0 เป็น 1, บิตอื่นเหมือนเดิมเป๊ะ)
```

สรุป 3 บรรทัดรวมกัน
1. mov eax, cr0 — อ่านค่าปัจจุบันของ CR0 ออกมาเก็บใน eax ก่อน (เพราะ CPU ไม่อนุญาตให้สั่ง or cr0, 1 โดยตรง)

2. or eax, 1 — บังคับเฉพาะบิตที่ 0 (PE) ให้เป็น 1 ส่วนบิตที่เหลือคงค่าเดิมไว้

3. mov cr0, eax — เขียนค่าที่แก้แล้วกลับเข้าไปใน CR0 เพื่อ สลับ CPU เข้าสู่ Protected Mode ครับ
:::

---

### 11. Far Jump and Changing Code Segment

หลังจากเปิด Protection Enable Bit แล้ว

```asm
mov eax, cr0
or eax, 1
mov cr0, eax
```

เราจะใช้

```asm
jmp 0x08:pm_entry
```

เพื่อโหลด CS ด้วย Code Segment Selector ที่เราสร้างไว้ใน GDT และเปลี่ยนไป Execute คำสั่งภายใต้ Code Segment แบบ 32-bit

| Component | Meaning |
|---|---|
| `0x08` | Code Segment Selector |
| `pm_entry` | Offset ของคำสั่งปลายทาง |

---

### Far Jump ใน Real Mode

```asm
jmp 0x0000:0x8000
```

$$Physical\ Address=(0\times16)+0x8000$$

### Far Jump ใน Protected Mode

```asm
jmp 0x08:pm_entry
```

$$Linear\ Address=DescriptorBase+Offset$$

---


![](16bit_to_32bit.png)

:::{.notes}

1. จุดเริ่มต้น (01): 16-bit Real Mode — โหมดเริ่มต้นตอนเปิดเครื่อง (จำกัดหน่วยความจำ 1 MB, ใช้ Segment:Offset แบบ 16 บิต)

2. จุดเปลี่ยนผ่าน (02–04): LGDT และ Set CR0.PE = 1 — โหลดตาราง GDT แล้วเปิดสวิตช์เข้าสู่ Protected Mode

3. จุดจบและเริ่มรัน 32-bit (05–08): Far JMP 0x08:pm_entry — โหลด Code Segment Descriptor (0x08) ซึ่งมีค่า D/B = 1 (Default size = 32 bits) ทำให้ CPU สลับมาตีความคำสั่งและใช้ Address แบบ 32-bit ได้เต็มรูปแบบครับ
:::

---

### 12. BITS 16 vs. BITS 32

เป็น **Assembler Directives** ที่ใช้บอก NASM ว่าโค้ดส่วนนี้จะถูกรันบน CPU ที่อยู่ในโหมดใด เพื่อให้ NASM เข้ารหัส Machine Code ได้สอดคล้องกับโหมดนั้น (ไม่ได้เป็นคำสั่งที่ทำให้ CPU เปลี่ยนโหมดเอง)

- เมื่อเจอ `bits 16` — NASM จะเข้ารหัสโดยถือว่า **Default Operand/Address Size เป็น 16-bit** (หากมีคำสั่ง 32-bit จะเติม prefix `0x66` / `0x67` ให้)

```asm
bits 16
```
- เมื่อเจอ `bits 32` — NASM จะเข้ารหัสโดยถือว่า **Default Operand/Address Size เป็น 32-bit** (หากมีคำสั่ง 16-bit จะเติม prefix `0x66` / `0x67` ให้)


```asm
bits 32
```

---

### Example Prefix Operand Size

- ในกรณี Operand ขนาด 16-bit (ax)
- Byte 0x66 คือ Operand-Size Override Prefix

```asm
mov ax, 5
```

| NASM Mode | Machine Code | Size |
|---|---|---:|
| BITS 16 | `B8 05 00` | 3 Bytes |
| BITS 32 | `66 B8 05 00` | 4 Bytes |

---

### Example Prefix Operand Size (cont.)

- ในกรณี Operand ขนาด 32-bit (eax)
- Byte 0x66 คือ Operand-Size Override Prefix

```asm
mov eax, 5
```

| NASM Mode | Machine Code | Size |
|---|---|---:|
| BITS 16 | `66 B8 05 00 00 00` | 6 Bytes |
| BITS 32 | `B8 05 00 00 00` | 5 Bytes |

---

### Example Prefix Address Size

- ในกรณี Memory Addressing ขนาด 16-bit (`[bx]`)
- Byte `0x67` คือ Address-Size Override Prefix

```asm
mov al, [bx]
```

| NASM Mode | Machine Code | Size |
| :--- | :--- | ---: |
| BITS 16 | `8A 07` | 2 Bytes |
| BITS 32 | `67 8A 07` | 3 Bytes |

---

### Example Prefix Address Size (cont.)

- ในกรณี Memory Addressing ขนาด 32-bit (`[ebx]`)
- Byte `0x67` คือ Address-Size Override Prefix

```asm
mov al, [ebx]
```

| NASM Mode | Machine Code | Size |
| :--- | :--- | ---: |
| BITS 16 | `67 8A 03` | 3 Bytes |
| BITS 32 | `8A 03` | 2 Bytes |


---

### CPU Mode

ส่วนการเปลี่ยน CPU Mode เป็นหน้าที่ของคำสั่งที่ CPU Execute จริง

| Statement | ผู้ดำเนินการ | Purpose |
|---|---|---|
| `bits 16` | NASM | สร้าง Machine Code ตามค่าเริ่มต้นแบบ 16-bit |
| `lgdt [gdtr]` | CPU | โหลด GDTR |
| `mov cr0, eax` | CPU | กำหนด Control Register (เปิดบิต PE = 1 เพื่อเข้า Protected Mode) |

---

### CPU Mode (cont.)

| Statement | ผู้ดำเนินการ | Purpose |
|---|---|---|
| `jmp 0x08:pm_entry` | CPU | โหลด Code Segment ใหม่ (CS = 0x08) และ flush prefetch queue เพื่อเริ่มรันแบบ 32-bit |
| `bits 32` | NASM | สร้าง Machine Code ตามค่าเริ่มต้นแบบ 32-bit |

---

### 13. Initializing 32-bit Protected Mode

หลังจากเข้าสู่ Code Segment แบบ 32-bit แล้ว เราต้องกำหนดค่า Segment Registers อื่นและเตรียม Stack ใหม่

```asm
bits 32

pm_entry:

    mov ax, 0x10

    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ss, ax
    mov esp, 0x90000
```

---

### 13. Initializing 32-bit Protected Mode

| Register | Value | Description |
|---|---|---|
| CS | 0x08 | Code Segment Selector |
| DS | 0x10 | Data Segment Selector |
| ES | 0x10 | Extra Segment Selector |
| FS | 0x10 | Additional Segment |
| GS | 0x10 | Additional Segment |
| SS | 0x10 | Stack Segment Selector |
| ESP | 0x90000 | Initial Stack Pointer |

:::{.notes}

ทำไม ESP จึงเป็น 0x90000?
ผมเลือกตำแหน่งนี้สำหรับการทดลองบน QEMU เพื่อให้ Stack อยู่ห่างจากพื้นที่ Bootloader และ Stage 2 และยังอยู่ต่ำกว่า 1 MiB

ในการพัฒนา OS จริงต้องตรวจสอบ Memory Map ก่อนเลือกพื้นที่ใช้งาน

:::


---

### 16-bit Stack vs 32-bit Stack


| Property | 16-bit | 32-bit |
|---|---|---|
| Stack Pointer | SP | ESP |
| Base Pointer | BP | EBP |
| Default PUSH Size | 2 Bytes | 4 Bytes |
| Default POP Size | 2 Bytes | 4 Bytes |
| Near CALL Return Address | 2 Bytes | 4 Bytes |

---

### Example 7 - 32-bit Stack

::::{.columns}

:::{.column}

```asm
mov eax, 0x12345678

push eax

pop ebx

nop
```

:::

::: {.column}

#### Step 1 — Initial State

```
ESP = 0x00090000
EAX = 0x12345678
```

:::

::::

---

### Example 7 - 32-bit Stack (cont.)

::::{.columns}

:::{.column}

```asm
mov eax, 0x12345678

push eax

pop ebx

nop
```

:::

::: {.column}

#### Step 2 — PUSH EAX

$$
\begin{aligned}
ESP&=0x90000-4 \\
&=\boxed{0x8FFFC}
\end{aligned}
$$

:::

::::


---

### Example 7 - 32-bit Stack (cont.)

::::{.columns}

:::{.column}

```asm
mov eax, 0x12345678

push eax

pop ebx

nop
```

:::

::: {.column}

#### Memory Layout

| Address | Data |
|---|---|
| `0x8FFFF` | 12 |
| `0x8FFFE` | 34 |
| `0x8FFFD` | 56 |
| `0x8FFFC` | 78 ← ESP |


:::

::::

---

### Example 7 - 32-bit Stack (cont.)

::::{.columns}

:::{.column}

```asm
mov eax, 0x12345678

push eax

pop ebx

nop
```

:::

::: {.column}

#### Step 3 — POP EBX

```
EBX = 0x12345678
ESP = 0x00090000
```


:::

::::

---

### A20 Gate

- พิจารณา Logical Address ใน Real Mode เพื่อคำนวณหา Physical Address

```
FFFF:0010
```

$$
\begin{aligned}
\text{Physical Address}&=(0xFFFF\times16)+0x0010 \\
&=0xFFFF0+0x0010 \\
&=\boxed{0x100000}
\end{aligned}
$$


---

### A20 Gate (cont.)

- Address นี้ตรงกับตำแหน่ง 1 MiB พอดี และต้องใช้ Address Bit หมายเลข 20 

- Intel 8086 ดั้งเดิมมี Address Bus เพียง 20 bits (0-19) จึงเกิด Address Wraparound

| A20 | Address ที่ร้องขอ | Address ที่เข้าถึง |
|---|---|---|
| Disabled | 0x100000 | 0x000000 |
| Enabled | 0x100000 | 0x100000 |

::: {.notes}
ทำไมจึงสำคัญ?
Kernel จำนวนมากนิยมโหลดไว้ที่ Address ตั้งแต่ 1 MiB ขึ้นไป หาก A20 ถูกปิดอยู่ การเข้าถึง Memory อาจไปทับข้อมูลบริเวณต่ำกว่า 1 MiB

สำหรับ Lab 10 นี้ ผมออกแบบให้ Address ที่มีการใช้งานจริงทั้งหมดอยู่ต่ำกว่า 1 MiB จึงสามารถแยกหัวข้อการตรวจสอบและเปิด A20 ไปไว้ใน Lab 11 ได้

- ระบบเก่าจะปิด A20 เอาไว้เป็นค่า Default หรือบางทีต้องการเข้าถึง RAM เกิน 1 MiB ถึงค่อยเปิด
- แต่ถ้าระบบใหม่ๆ จะเปิดเอาไว้อยู่แล้ว
:::

---

### 15. Implementing Protected Mode

- Stage 1: อ่าน Sector 2 and load Stage 2 at 0x8000
- Stage 2: Prepare Protected Mode, enter 32-bit Protected Mode

---

### 15. Implementing Protected Mode (cont.)

- วิเคราะห์การทำงานของโปรแกรม

| Phase | CPU Environment | Operation |
|---|---|---|
| 1 | Real Mode | Execute Stage 1 |
| 2 | Real Mode | Load Stage 2 |
| 3 | Real Mode | Display Real Mode Message |
| 4 | Real Mode | Disable Interrupts |
| 5 | Real Mode | Load GDT |
| 6 | Mode Transition | Set CR0.PE |

::: {.notes}
ในโค้ดจริง CLI ทำงานตั้งแต่เริ่ม Stage 2 ก่อนแสดงข้อความ เพื่อป้องกัน Maskable Interrupt ระหว่างเตรียมเปลี่ยน Mode
:::
---

### 15. Implementing Protected Mode (cont.)

| Phase | CPU Environment | Operation |
|---|---|---|
| 7 | Protected Mode | Far Jump |
| 8 | 32-bit Protected Mode | Initialize Segment Registers |
| 9 | 32-bit Protected Mode | Initialize ESP |
| 10 | 32-bit Protected Mode | Display Protected Mode Message |
| 11 | 32-bit Protected Mode | Test PUSH and POP |

::: {.notes}
ในโค้ดจริง CLI ทำงานตั้งแต่เริ่ม Stage 2 ก่อนแสดงข้อความ เพื่อป้องกัน Maskable Interrupt ระหว่างเตรียมเปลี่ยน Mode
:::

---

### 16. Why Can't We Continue Using BIOS Interrupts?

- ใน Real Mode CPU ใช้ IVT เพื่อหาตำแหน่ง BIOS Handler

```asm
mov ah, 0x0E
mov al, 'A'

int 0x10
```

---

### 16. Why Can't We Continue Using BIOS Interrupts? (cont.)

- แต่เมื่อเข้าสู่ Protected Mode กลไก Interrupt จะใช้โครงสร้างที่เรียกว่า Interrupt Descriptor Table (IDT)

- เราจึงใช้ `out` เพื่อแสดงข้อความผ่าน QEMU Debug Port แทนการเรียก BIOS หลังเปลี่ยน Mode

```asm
out 0xE9, al
```

::: {.notes}

ทำไมยังไม่ใช้ STI?
ใน Lab นี้เรายังไม่ได้สร้าง IDT และ Interrupt Handlers ที่เหมาะสมสำหรับ Protected Mode

จึงจำเป็นต้องคง IF = 0 ไว้ก่อน

ถ้าพยายามเปิด Interrupt โดยยังไม่ได้เตรียม Environment ให้ถูกต้อง อาจเกิด Exception ต่อเนื่องจนถึง Triple Fault และ CPU Reset

อย่างไรก็ตาม CLI ไม่ได้ป้องกัน CPU Exceptions หรือ NMI ดังนั้นโค้ดและ Descriptor ยังต้องถูกต้องด้วย
:::

---

| Property | Real Mode | 32-bit Protected Mode |
|---|---|---|
| Interrupt Table | IVT | IDT |
| Entry Size | 4 Bytes | 8 Bytes |
| Handler Address | Segment:Offset | Selector และ Offset |
| Privilege Checking | ไม่มีแบบ Protected Mode | รองรับ |
| Legacy BIOS Handler | เรียกใช้ได้โดยตรง | ต้องใช้กลไกเพิ่มเติม |

::: {.notes}

ทำไมยังไม่ใช้ STI?
ใน Lab นี้เรายังไม่ได้สร้าง IDT และ Interrupt Handlers ที่เหมาะสมสำหรับ Protected Mode

จึงจำเป็นต้องคง IF = 0 ไว้ก่อน

ถ้าพยายามเปิด Interrupt โดยยังไม่ได้เตรียม Environment ให้ถูกต้อง อาจเกิด Exception ต่อเนื่องจนถึง Triple Fault และ CPU Reset

อย่างไรก็ตาม CLI ไม่ได้ป้องกัน CPU Exceptions หรือ NMI ดังนั้นโค้ดและ Descriptor ยังต้องถูกต้องด้วย
:::
---

### 17. Running

::: {.notes}

```bash
cd bootloader/lab10
make run
```

:::

- OUTPUT

```
Stage 1 - reading sector 2
Stage 2 - Real Mode
Stage 2 - 32-bit Protected Mode
```

---

### Debug

| Register | Before LGDT | After Far Jump | Before HLT |
|---|---|---|---|
| CR0.PE | 0 | 1 | 1 |
| CS | 0000 | 0008 | 0008 |
| DS | 0000 | 0000 | 0010 |
| SS | 0000 | 0000 | 0010 |
| ESP | SP เดิม | SP เดิม | 00090000 |
| EBX | — | — | 12345678 |

::: {.notes}

- Terminal 1

```bash
make debug
```

- Terminal 2

```bash
cd bootloader/lab10
gdb -q -x trace.gdb
```

ถ้า Terminal ที่สองอยู่ใน Directory lab10 แล้ว ให้ข้ามคำสั่ง cd

ผมเตรียม GDB Script สำหรับหยุดและแสดง CPU State สามตำแหน่งไว้ให้แล้ว โดยใช้ Port 1236 เพื่อแยกจาก Lab ก่อนหน้า


- ให้สังเกตค่า CR0 โดยเฉพาะ Bit 0 (ดูจาก บิต 0 สุดท้าย ที่เหลือไม่ต้องสนใจ)

```bash
p/x $cr0
```

- ตรวจสอบ GDT จะเห็นได้ว่า data segment จะโดนเปลี่ยน

```bash
x/3gx 0x8058
```
- สาเหตุเกิดจาก CPU เองเป็นคนเข้าไปแก้บิตที่ 0 ของ Access Byte (Accessed bit) ให้เป็น 1 โดยอัตโนมัติครับ:
    - 0x92 = 1001 0010₂ → บิตที่ 0 (A = Accessed) เป็น 0 (ค่าตั้งต้นที่คุณเขียนไว้ใน stage2.asm)
    - 0x93 = 1001 0011₂ → บิตที่ 0 (A = Accessed) เป็น 1

- พอเปลี่ยนเป็น 1 เพื่อบอกว่า Segment นี้ถูกใช้งานแล้ว

- ตรวจสอบ Stack

```bash
x/1wx 0x8fffc
```

- OUTPUT

```bash
0x8fffc: 0x12345678
```

| Register | ผลทดสอบ |
|---|---|
| EIP | 0x804A |
| CR0 | 0x11 |
| CS | 0x08 |
| DS | 0x10 |
| ESP | 0x90000 |
| EBX | 0x12345678 |

:::

---

## Loading and Executing a C Kernel

---

### Normal C Program Execution

![](normal_c_execution.png)

::: {.notes}

ในระบบ Linux ปกติ Kernel และ Runtime Environment ช่วยจัดเตรียมสิ่งต่าง ๆ ให้โปรแกรมก่อนเรียก main()

แต่ถ้าเรากำลังเขียน Kernel เอง จะยังไม่มี Operating System มาทำหน้าที่เหล่านี้ให้
:::

---

### Hosted vs Freestanding Environment

ภาษา C รองรับ Execution Environment สองรูปแบบหลัก

1. Hosted Environment
- เป็น Environment ที่มีสิ่งอำนวยความสะดวกตามมาตรฐาน Hosted C เช่น Standard Library และกลไกเริ่มต้นโปรแกรม

```c
#include <stdio.h>
#include <stdlib.h>
int main(void)
{
    int *p = malloc(sizeof(int));
    if (p == NULL)
        return 1;
    *p = 100;
    printf("%d\n", *p);
    free(p);
    return 0;
}
```

---

2. Freestanding Environment
- เป็น Environment ที่สามารถทำงานได้โดยไม่มีระบบปฏิบัติการรองรับ และมีข้อกำหนดเกี่ยวกับ Standard Library จำกัดกว่า Hosted Environment

:::: {.columns}


::: {.column}

- พบได้ในงานประเภท
    - Operating System Kernel
    - Bootloader
    - Embedded Systems
    - Firmware
    - Bare-metal Programming
:::

:::{.column}

```c
void kmain(void)
{
    while (1) {
    }
}
```
:::

::::

---

### GCC Option

```bash
gcc -m32 -ffreestanding -c kernel.c -o kernel.o
```



- `-ffreestanding` เป็นการแจ้ง GCC ว่าโปรแกรมจะทำงานใน Freestanding Environment 
- และ -m32 เพื่อบอกให้ compiler คอมไพล์โค้ดออกมาเป็น สถาปัตยกรรม x86 แบบ 32-bit (i386)

- ในการทำ Bootable Kernel จะมีขั้นตอนอื่นๆเพิ่มเติมเช่น Link และ Load

---

### Compilation Process

```bash
gcc main.c -o main
```

![](compilation_process.png)

---

### Compilation Process (cont.)

| Stage | Input | Output | Tool |
|---|---|---|---|
| Preprocessing | `.c` | `.i` | CPP |
| Compilation | `.i` | `.s` | GCC Compiler |
| Assembling | `.s` | `.o` | GNU Assembler |
| Linking | `.o` | Executable | GNU Linker |

---

### Example 1 — Observing Compilation Stages

```c {filename="example.c"}
#define VALUE 10

int add(int a, int b)
{
    return a + b;
}

int main(void)
{
    int result = add(VALUE, 20);

    return result;
}
```

---

### Step 1 - Preprocessing

```bash
gcc -E example.c -o example.i
```


:::{.notes}

- ดูข้างในไฟล์

```bash
cat example.i
```

- OUTPUT

```c
int result = add(10, 20);
```
:::

---

### Step 2 - Compilation

- Assembly ที่ GCC สร้างอาจแตกต่างกันตาม Architecture, Compiler Version และ Optimization Level

:::{.notes}


- compile ปกติ (ระบบจะเปิดฟีเจอร์ความปลอดภัยอย่าง Intel CET (endbr64) และ Debug/Unwind info (.cfi_*) มาให้เป็นค่าเริ่มต้น)

```bash
gcc -S -O0 -masm=intel example.c -o example.s
```

- อันนี้จะตัด metadata ออก

```bash
gcc -S -O0 -masm=intel -fno-asynchronous-unwind-tables -fno-dwarf2-cfi-asm -fcf-protection=none -fno-ident example.c -o example.s
```


```bash
cat example.s
```

- OUTPUT

```asm
add:
    push rbp
    mov rbp, rsp

    mov DWORD PTR -4[rbp], edi
    mov DWORD PTR -8[rbp], esi

    mov edx, DWORD PTR -4[rbp]
    mov eax, DWORD PTR -8[rbp]

    add eax, edx

    pop rbp
    ret
```
:::

```bash
gcc -S -O0 -masm=intel example.c -o example.s
```

---

### Step 3 - Assembling

```bash
gcc -c example.c -o example.o
```

::: {.notes}

- ตรวจสอบ

```bash
file example.o
```

- OUTPUT

```
example.o: ELF 64-bit LSB relocatable, x86-64, version 1 (SYSV), not stripped
```

:::

---

### Step 4 - Linking

```bash
gcc example.o -o example
```

::: {.notes}

- ตรวจสอบ

```bash
file example
```

```
example: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=251403ac58696d8314f7c851c505a25de8788972, for GNU/Linux 3.2.0, not stripped
```

- แล้วทดลองรัน

```bash
./example
echo $?
```

- OUTPUT

```bash
30
```

GCC เป็น Compiler Driver ที่สามารถประสานงานหลายขั้นตอน รวมถึงเรียก Assembler และ Linker ให้ผู้พัฒนาได้

เมื่อเราสร้าง Kernel เราจะเข้ามาควบคุมขั้นตอนเหล่านี้ละเอียดขึ้น
:::

---

### Object Files and Symbols

### Example 2 - Multiple Source Files

```c{filename="add.c"}
int add(int a, int b)
{
    return a + b;
}
```

```c{filename="main.c"}
extern int add(int a, int b);

int main(void)
{
    return add(10, 20);
}
```

- compile แยกกัน

```bash
gcc -c add.c -o add.o
gcc -c main.c -o main.o
```


---

### Symbol Table


:::: {.columns}

:::{.column}

```bash 
nm add.o
```

- OUTPUT

```txt
0000000000000000 T add
```

:::

:::{.column}


```bash
nm main.o
```

- OUTPUT

```txt
                 U add
0000000000000000 T main
```

:::
::::

| Symbol Type | Meaning |
|---|---|
| T | Symbol อยู่ใน Code Section |
| D | Initialized Data |
| B | BSS |
| R | Read-only Data |
| U | Undefined Symbol |

:::{.notes}
ตัว U add ใน main.o หมายความว่า main.o ต้องการเรียกใช้ Function add แต่ยังไม่มีตำแหน่งของ Function ดังกล่าวอยู่ใน Object File นี้
:::

---

### Link File

#### Partial Linking (Relocatable Linking)

```bash
ld -r main.o add.o -o combined.o
```

- ดูสถานะ Symbol

```bash
nm combined.o
```

- OUTPUT

```
0000000000000019 T add
0000000000000000 T main
```

---

#### Excutable File

```bash
gcc combined.o -o program
```

- หรือ

```bash
gcc main.o add.o -o program
```

![](link_program.png)

---

### Calling C Functions from Assembly

:::: {.columns}

::: {.column}

```asm
bits 32

global _start
extern kmain

section .text

_start:

    call kmain

    cli

stop:
    hlt
    jmp stop
```

:::

::: {.column}

```c
void kmain(void)
{
    int a = 5;
    int b = 3;

    int result = a + b;
}
```

:::
::::

---

![](combine_c_and_assembly.png)

---

### GLOBAL and EXTERN

| NASM Directive | Description |
|---|---|
| `global _start` | ประกาศ Symbol ให้ Object File อื่นอ้างถึงได้ |
| `extern kmain` | ประกาศว่า Symbol นี้ถูกนิยามไว้ภายนอก |
| `call kmain` | เรียก Function โดย Linker จะช่วยแก้ไขตำแหน่งปลายทาง |

::: {.notes}
ใครเป็นผู้กำหนดชื่อ kmain()?
- ผู้พัฒนา Kernel เป็นผู้กำหนดเอง

สามารถตั้งชื่ออื่นได้ เช่น

```c
void kernel_main(void)
{
}
```
- แล้วเปลี่ยน Assembly เป็น

```asm
extern kernel_main

call kernel_main
```

- ชื่อ kmain() เป็นธรรมเนียมที่นิยมใช้ในการพัฒนา Kernel

:::

---

### ELF File Structure

ELF ย่อมาจาก Executable and Linkable Format

เป็นรูปแบบไฟล์ที่ใช้จัดเก็บ Object Files, Executable Files และ Shared Libraries บนระบบ Unix-like หลายระบบ


---

### Important ELF Sections

| Section | Description |
|---|---|
| `.text` | Machine Instructions |
| `.rodata` | Read-only Data |
| `.data` | Initialized Global และ Static Variables |
| `.bss` | Zero-initialized และ Uninitialized Static Storage |
| `.symtab` | Symbol Table |
| `.strtab` | Symbol Names |
| `.debug_info` | Debug Information |
| `.debug_line` | Source Line Information |

---

### Exercise 3 — Global vs Local Variables


```c
int a = 100;

int b;

const int c = 50;

void kmain(void)
{
    int x = 10;
    int y = 20;

    b = x + y + a + c;
}
```

---

- โดยทั่วไปเมื่อ Compile แบบไม่ Optimize จะมีการจัดเก็บดังนี้

| Component | Typical Location |
|---|---|
| `a` | `.data` |
| `b` | `.bss` |
| `c` | `.data` |
| `message` | `.rodata` |
| `add()` | `.text` |
| `result` | Stack หรือ Register |
| `x`, `y` | Stack หรือ Register ตาม Calling Convention |


::: {.notes}

- To check

```bash
nm add.o
```

- D a → ตัวพิมพ์ใหญ่ D = อยู่ใน section .data (global ที่กำหนดค่าเริ่มต้นแล้ว)

- B b → ตัวพิมพ์ใหญ่ B = อยู่ใน section .bss (global ที่ยังไม่กำหนดค่าเริ่มต้น)

- d c → ตัวพิมพ์เล็ก d = อยู่ใน section .data (แต่เป็น local/internal linkage เพราะใส่ static)

- R message → ตัวพิมพ์ใหญ่ R = อยู่ใน section .rodata (read-only data เพราะเป็น const)

- T add → ตัวพิมพ์ใหญ่ T = อยู่ใน section .text (code/function)


```bash
readelf -s add.o
```

```
 Num:    Value          Size Type    Bind   Vis      Ndx Name
     0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND 
     1: 0000000000000000     0 FILE    LOCAL  DEFAULT  ABS add.c
     2: 0000000000000000     0 SECTION LOCAL  DEFAULT    1 .text
     3: 0000000000000004     4 OBJECT  LOCAL  DEFAULT    2 c
     4: 0000000000000000     4 OBJECT  GLOBAL DEFAULT    2 a
     5: 0000000000000000     4 OBJECT  GLOBAL DEFAULT    3 b
     6: 0000000000000000     6 OBJECT  GLOBAL DEFAULT    4 message
     7: 0000000000000000    30 FUNC    GLOBAL DEFAULT    1 add
```

```bash
objdump -t add.o
```

จะได้

```
add.o:     file format elf64-x86-64

SYMBOL TABLE:
0000000000000000 l    df *ABS*  0000000000000000 add.c
0000000000000000 l    d  .text  0000000000000000 .text
0000000000000004 l     O .data  0000000000000004 c
0000000000000000 g     O .data  0000000000000004 a
0000000000000000 g     O .bss   0000000000000004 b
0000000000000000 g     O .rodata        0000000000000006 message
0000000000000000 g     F .text  000000000000001e add
```

:::

---

![](elf_file_structure.png)

::: {.notes}

- ทำไมต้องแยก .bss?
สมมติว่ามีการประกาศ

```c
int buffer[10000];
```

- หาก int มีขนาด 4 Bytes

$$10000\times4=40,000\ Bytes$$

ระบบสามารถบันทึกเพียงข้อมูลว่าต้องจองพื้นที่ 40,000 Bytes และกำหนดให้เป็นศูนย์ขณะเตรียมโปรแกรม โดยไม่ต้องจัดเก็บ Byte ที่เป็นศูนย์ทั้งหมดลงในไฟล์

สำหรับ Kernel ที่เราสร้างเอง เราต้องจัดเตรียมการล้าง .bss ด้วย
:::

---

### Linker Script

- ในโปรแกรม C ทั่วไป Linker มี Default Linker Script ให้ใช้งานอยู่แล้ว

- แต่เมื่อเขียน Kernel เราต้องควบคุมตำแหน่งที่ Kernel จะอยู่ใน Memory ให้ตรงกับตำแหน่งที่ Bootloader โหลดเข้ามา

---

### Example 4 - Minimal Linker Script

:::: {.columns}

:::{.column}

```ld
OUTPUT_FORMAT(elf32-i386)

ENTRY(_start)

SECTIONS
{
    . = 0x10000;

    .text :
    {
        *(.text*)
    }


```
:::
:::{.column}

```ld
    .rodata :
    {
        *(.rodata*)
    }

    .data :
    {
        *(.data*)
    }

    .bss :
    {
        *(.bss*)
    }
}
```

:::

::::

---

### อธิบายแต่ละส่วน

| Statement | Description |
|---|---|
| `OUTPUT_FORMAT(elf32-i386)` | สร้าง ELF แบบ 32-bit x86 |
| `ENTRY(_start)` | กำหนด Entry Point ใน ELF |
| `. = 0x10000` | กำหนดตำแหน่งเริ่มต้นของ Section ถัดไป |
| `*(.text*)` | รวม Code Sections จาก Object Files |
| `*(.rodata*)` | รวม Read-only Data |
| `*(.data*)` | รวม Initialized Data |
| `*(.bss*)` | รวม BSS Sections |

::: {.notes}

- เครื่องหมาย . ใน Linker Script เรียกว่า Location Counter

- ทำไมต้องกำหนด 0x10000?
เพราะเรากำหนดให้ Stage 2 อ่าน Kernel จาก Disk เข้ามายัง Physical Address 0x10000

ดังนั้นตำแหน่งต่อไปนี้จะต้องสอดคล้องกัน

| Component | Address |
|---|---|
| BIOS Disk Read Destination | `0x10000` |
| Linker Script | `0x10000` |
| Kernel Entry Code | `0x10000` |
| Jump Destination | `0x10000` |


นี่เป็นจุดที่นักศึกษาจะเห็นความสัมพันธ์ระหว่าง Linking และ Loading
:::

---

### Designing Our Kernel Memory Layout

| Physical Address | Size | Description |
|---|---:|---|
| `0x00000 – 0x003FF` | 1 KiB | IVT |
| `0x00400 – 0x004FF` | 256 Bytes | BIOS Data Area |
| ต่ำกว่า `0x07C00` | — | 16-bit Stack ของ Lab |

---

### Designing Our Kernel Memory Layout (cont.)

| Physical Address | Size | Description |
|---|---:|---|
| `0x07C00 – 0x07DFF` | 512 Bytes | Stage 1 |
| `0x08000 – 0x081FF` | 512 Bytes | Stage 2 |
| `0x10000 – 0x10FFF` | 4 KiB | Kernel |
| `0x90000` | — | Initial 32-bit Stack Pointer |

---

### Disk Layout

| Sector | File Offset | Content |
|---|---|---|
| 1 | `0x0000` | Stage 1 |
| 2 | `0x0200` | Stage 2 |
| 3–10 | `0x0400 – 0x13FF` | Kernel และ Padding |

- Kernel มีพื้นที่ที่กำหนดไว้ 8 Sectors

$$8\times512=4096\ Bytes$$

::: {.notes}

- ทำไมถึงยังไม่โหลด Kernel ที่ 0x100000?

เพื่อไม่ให้บทเรียนนี้ซับซ้อนเกินไป (เพราะต้องสอนเรื่อง A20 และวิธี copy Kernel ขึ้นไปเหนือ 1 MiB เพิ่มอีก) จึงตั้งใจวางทุกอย่างไว้ต่ำกว่า 1 MiB ไปก่อน (0x7C00, 0x8000, 0x10000) นักศึกษาจะได้โฟกัสแค่ขั้นตอนหลัก คือ Compile → Link → Load Kernel ให้รันได้ก่อนครับ

:::

---

![](kernel_memory_layout.png)

---

### Implementing the Bootloader

::: {.notes}

- อยู่ใน folder

bootloader/lab11/ex5/stage2.asm

:::

1. Loading Kernel from Disk

| Register | Value | Description |
|---|---|---|
| AH | 02 | Read Sectors |
| AL | 08 | อ่าน 8 Sectors |
| CH | 00 | Cylinder 0 |
| CL | 03 | เริ่มต้น Sector 3 |
| DH | 00 | Head 0 |
| DL | Boot Drive | รับต่อมาจาก Stage 1 |
| ES | 1000 | Destination Segment |
| BX | 0000 | Destination Offset |

---

### Physical Address Calculation

$$
\begin{aligned}
ES:BX&=1000:0000 \\
Physical\ Address&=(0x1000\times16)+0 \\
&=\boxed{0x10000}
\end{aligned}
$$

---

2. Switching to Protected Mode

:::: {.columns}

::: {.column}

```asm
bits 32

pm_entry:

    mov ax, 0x10

    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ss, ax
    mov esp, 0x90000

    cld
    mov eax, 0x10000
    jmp eax
```
:::

::: {.column}

```asm
; เติม 0x00 ให้ตาราง GDT 
; เริ่มที่ขอบเขต 8-byte
align 8, db 0

gdt:

    dq 0
    dq 0x00CF9A000000FFFF
    dq 0x00CF92000000FFFF

gdtr:

    dw gdtr - gdt - 1
    dd gdt

times 512-($-$$) db 0
```

:::
::::

---

![](stage2_flow.png)

---

### Kernel Entry Point

1. Kernel Marker

```asm
jmp short init

dw 0

db 'K1'
```

---

### ผลที่ได้จากการ Assemble และ Link จริง

| Physical Address | Data | Description |
|---|---|---|
| 10000 | EB | JMP |
| 10001 | 04 | Relative Offset |
| 10002 | 00 | Reserved |
| 10003 | 00 | Reserved |
| 10004 | 4B | ASCII K |
| 10005 | 31 | ASCII 1 |
| 10006 | FC | CLD |

---

### ดังนั้น Stage 2 จึงตรวจสอบด้วย


- หากข้อมูล (Marker) ไม่ตรงกัน  Bootloader จะแสดง Error และหยุดการทำงาน

```asm
cmp word [es:4], 0x314B ; K1
```

---

### 2. Initializing BSS

```asm
xor eax, eax          ; AL  = 0              (ตรงตาราง: ค่าที่จะเขียน)
mov edi, __bss_start  ; EDI = จุดเริ่มต้น       (ตรงตาราง: Address ปลายทาง)
mov ecx, __bss_end    ; ECX = จุดสิ้นสุด       (พักไว้เพื่อคำนวณเฉยๆ)
sub ecx, edi          ; ECX = ขนาด (Bytes)   (ตรงตาราง: จำนวน Bytes)
cld                   ; DF  = 0              (ตรงตาราง: ทิศทางเดินหน้า)
rep stosb             ; เริ่มทำงานจริงโดยใช้ AL, EDI, ECX, DF
```

- คำสั่ง `stosb` จะนำ `AL` ไปเขียนยัง Memory ที่ `ES:EDI` อ้างถึง และเพิ่ม `EDI` เมื่อ `DF` = 0

- ส่วน `rep stosb` จะทำซ้ำตามจำนวนที่กำหนดใน `ECX`


::: {.notes}


จุดที่อาจทำให้สับสนคือ ECX ถูกใช้งาน "2 จังหวะ" ในโค้ดชุดเดียวกัน:

1. จังหวะที่ 1 (เตรียมข้อมูลก่อนเรียก rep stosb):

เรายืม ECX มาเก็บค่า __bss_end ชั่วคราวก่อน: mov ecx, __bss_end

จากนั้นสั่ง sub ecx, edi เพื่อเอา (Address สิ้นสุด) - (Address เริ่มต้น)

ผลลัพธ์ที่ได้คือ จำนวน Bytes แล้วเก็บกลับลงใน ECX พอดี

2. จังหวะที่ 2 (ตอนรันคำสั่ง rep stosb):

ตอนนี้ ECX ไม่ใช่ Address แล้ว แต่เป็น "จำนวน Bytes" ตรงตามตารางเลยครับ

CPU จะอ่านค่าจาก 4 ตัวนี้ตามตารางเป๊ะ:

AL = 0 (ค่าที่จะเขียน)

EDI = __bss_start (Address ปลายทางที่จะเริ่มเขียน)

ECX = ขนาดของ .bss ที่เพิ่งลบได้ (จำนวน Bytes ที่จะเขียนซ้ำ)

DF = 0 (เดินหน้าเพิ่มค่า EDI ทีละ 1 หลังเขียนเสร็จแต่ละไบต์)

จะคล้าย C

```c
unsigned char *p = bss_start;

while (p < bss_end)
{
    *p = 0;
    p++;
}
```

หรือ

```c
memset(bss_start, 0, bss_size);
```

:::

---

### 3. Calling kmain()

- ก่อน Execute `ESP = 0x00090000`

- เมื่อ Execute `call kmain` แบบ 32-bit

- หลัง Execute 

$$
\begin{aligned}
ESP&=0x90000-4 \\
&=\boxed{0x8FFFC}
\end{aligned}
$$

- Stack จะมีข้อมูลดังนี้

| Address | Data | Description |
|---|---|---|
| `0x90000` | — | Initial ESP |
| `0x8FFFC` | `0x0001001C` | Return Address ← ESP |

---

### 3. Calling kmain() (cont.)

- จากนั้น CPU เปลี่ยน `EIP` ไปยัง function `kmain()`

![](call_kmain.png)


---

### Writing Our First C Kernel

- จะไม่มีการใช้ Linux System call กับ Standard C Library เข้ามา

```c{filename="kernel.c"}
volatile unsigned int result;
static void print(const char *s){
    while (*s) {
        __asm__ volatile (
            "outb %0, $0xe9"
            :
            : "a"(*s)
        );
        ++s;
    }
}
void kmain(void){
    print("Lab 11 - kmain() in 32-bit C\r\n");
    result = 5 + 3;
    print("Returning to Assembly\r\n");
}
```

---

### 1. Global Variable

```c
volatile unsigned int result;
```

- ตัวแปรนี้มี Static Storage Duration และเริ่มต้นด้วยค่า 0

- ในไฟล์ที่ Build ได้ ตัวแปร `result` อยู่ใน `.bss`

- เราใช้ `volatile` เพื่อกำหนดให้ Compiler รักษาการเข้าถึงตัวแปรตามข้อกำหนดของ Volatile Object เหมาะกับการทดลองตรวจสอบผลผ่าน Debugger

```c
result = 5 + 3;
```

- จะได้

```
result = 8
```

---

### 2. Why Can't We Use printf()?

```c
void kmain(void)
{
    printf("Hello Kernel");
}
```

- ใน Environment นี้ยังไม่มี Header และ Implementation ของ printf() ที่เตรียมให้ Kernel

- หากประกาศ Function แล้วพยายาม Link โดยไม่มี Implementation ก็จะพบปัญหา Undefined Reference

- Kernel ต้องมีวิธีส่งข้อมูลออกไปยังอุปกรณ์จริงหรืออุปกรณ์จำลองด้วย

---

### 3. Inline Assembly

- สังเกตว่า Inline Assembly ของ GCC ตัวอย่างนี้ใช้ AT&T Syntax ขณะที่ไฟล์ .asm ของเราใช้ NASM Intel Syntax จึงมีลำดับ Operand ต่างกัน

```c
__asm__ volatile (
    "outb %0, $0xe9"
    :
    : "a"(*s)
);
```

- เทียบกับ NASM

```asm
mov al, 'A'
out 0xE9, al
```

---

### 3. Inline Assembly (cont.)

| Component | Description |
|---|---|
| `__asm__` | แทรก Assembly ใน C ด้วย GCC |
| `volatile` | บอก Compiler ให้คงการทำงานของ Inline Assembly ที่มีผลข้างเคียง |
| `outb` | ส่งข้อมูลขนาด 1 Byte ไปยัง I/O Port |
| `%0` | Operand ตัวแรก |
| `$0xe9` | หมายเลข Debug Port ของ QEMU |
| `"a"` | กำหนดให้ใช้ (al) |
| `*s` | ข้อมูลจริงที่จะถูกพิมพ์ |

::: {.notes}

คำว่า **`volatile`** แปลตรงตัวว่า **"ผันผวน / เปลี่ยนแปลงได้ง่าย"** แต่ในบริบทของการเขียนภาษา C และ Assembly (โดยเฉพาะ **`__asm__ volatile`** ที่คุณถามถึงก่อนหน้านี้) มันคือคำสั่งที่เอาไว้ **"ห้าม Compiler ปรับแต่ง (Optimize) หรือลบบล็อกนี้ทิ้ง"** ครับ

เพื่อให้เห็นภาพชัดขึ้น มี 2 ความหมายหลักในงานเขียน OS / Systems Programming:

---

### 1. ใน `__asm__ volatile (...)` (GCC Inline Assembly)

โดยปกติเวลา Compiler (เช่น `gcc -O2`) เห็นโค้ด Inline Assembly ที่ **ไม่มี Output** (สังเกตจากช่อง `: :` ที่ว่างไว้หลัง `outb`):

```c
__asm__ volatile (
    "outb %0, $0xe9"
    :            // <-- ไม่มี Output!
    : "a"(*s)
);

```

* **ถ้าไม่ใส่ `volatile`:** Compiler อาจมองว่า *"โค้ดนี้รับ Input เข้ามา แต่ไม่ได้คืนค่าอะไรกลับไปเลย แปลว่าไม่มีประโยชน์"* แล้วมันอาจ **ลบทิ้งไปเลย** หรือย้ายลำดับไปไว้ที่อื่น
* **พอใส่ `volatile`:** เป็นการบังคับ Compiler ว่า **"ห้ามลบทิ้ง ห้ามย้ายลำดับ และห้ามยุบรวม ถึงแม้จะดูเหมือนไม่มีผลลัพธ์ในภาษา C ก็ตาม"** เพราะมันมี Side Effect ภายนอก (ในที่นี้คือการส่งตัวอักษรออกไปที่ I/O Port `0xe9` ให้ QEMU แสดงผล)

---

### 2. ในการประกาศตัวแปร `volatile` (เช่น `volatile char *vga`)

ในงานเขียน Kernel หรือ Embedded เช่น การเขียนตัวอักษรลง Video Memory (`0xB8000`) หรืออ่านค่าจาก Hardware Register:

```c
volatile char *video = (volatile char *)0xB8000;

```

* **ถ้าไม่ใส่ `volatile`:** Compiler จะคิดว่าค่าใน Memory นั้นไม่มีทางเปลี่ยนเองได้ถ้าโค้ด C ไม่ได้แก้มัน จึงอาจแอบ Cache ค่าไว้ใน Register หรือถ้าเห็นการเขียนซ้ำที่เดิม 2 ครั้ง มันอาจลบครั้งแรกทิ้งแล้วเหลือแค่ครั้งสุดท้าย
* **พอใส่ `volatile`:** เป็นการบอก Compiler ว่า **"ค่าที่ตำแหน่ง Memory นี้อาจถูกเปลี่ยนแปลงจากภายนอกได้ตลอดเวลา (เช่น จาก Hardware, Interrupt หรือ Thread อื่น) ให้ไปอ่าน/เขียนจาก Memory จริงทุกครั้ง ห้ามแอบ Cache หรือตัดทิ้ง"**

---

**สรุปสั้นๆ:**
`volatile` คือการบอก Compiler ว่า **"เชื่อฉันเถอะ โค้ดนี้มีความสำคัญกับโลกภายนอก (Hardware/I/O) อย่าไปหวังดี Optimize หรือลบทิ้งนะ"** ครับ
:::

---

### Implementing the Linker Script

:::: {.columns}

::: {.column}

```ld
OUTPUT_FORMAT(elf32-i386)
ENTRY(_start)
PHDRS
{
    code PT_LOAD FLAGS(5);
    data PT_LOAD FLAGS(6);
}
SECTIONS
{
    . = 0x10000;
    .text :
    {
        KEEP(*(.entry))
        *(.text*)
    } :code
```

:::

::: {.column}

```ld

    .rodata :
    {
        *(.rodata*)
    }

    . = ALIGN(16);

    .data :
    {
        *(.data*)
    } :data

```

:::
::::

---

### Implementing the Linker Script

:::: {.columns}

::: {.column}

```ld
    .bss (NOLOAD) :
    {
        __bss_start = .;

        *(.bss*)
        *(COMMON)

        __bss_end = .;

    } :data

    ASSERT(_start == 0x10000,
           "Wrong kernel entry")

    ASSERT(. <= 0x11000,
"Kernel exceeds the lab's 4 KiB budget")
```

:::

::: {.column}

```ld
    /DISCARD/ :
    {
        *(.comment)
        *(.eh_frame*)
        *(.note*)
    }
}
```

:::
::::

---

### 1. Kernel Starting Address

```ld
. = 0x10000;
```

- กำหนดตำแหน่งเริ่มต้นที่ Kernel จะถูก Link ให้ทำงาน

### 2. Kernel Entry

```ld
KEEP(*(.entry))
```

- กำหนดให้ Machine Code จาก Section .entry ของ entry.asm อยู่ก่อน Code อื่น และรักษา Section นี้ไว้เมื่อใช้การตัด Section ที่ไม่ได้ใช้งาน

- เพราะ Bootloader ของเรากระโดดมายัง Address 0x10000 โดยตรง จึงต้องมีคำสั่งเริ่มต้นจริงอยู่ตรงนั้น

---

### 3. BSS Symbols

```ld
__bss_start = .;
```

```ld
__bss_end = .;
```

- สร้าง Symbol ที่ Assembly สามารถนำไปใช้คำนวณพื้นที่ที่ต้องกำหนดค่าให้เป็นศูนย์

---

### 4. Kernel Size Limit

```ld
ASSERT(. <= 0x11000,
       "Kernel exceeds the lab's 4 KiB budget")
```

- เนื่องจากเรากำหนดพื้นที่ Kernel ไว้ตั้งแต่ `0x10000 – 0x10FFF`

- หาก Kernel รวมพื้นที่ .bss มีขนาดเกินขอบเขตดังกล่าว Linker จะรายงาน Error

### 5. Program Headers

```ld
code PT_LOAD FLAGS(5);
data PT_LOAD FLAGS(6);
```

- กำหนด Permission ใน ELF

| Value | ELF Permission |
|---|---|
| 5 | Read + Execute |
| 6 | Read + Write |

---

### Building the Kernel

#### Step 1 - Assemble Kernel Entry

```bash
nasm -f elf32 -g -F dwarf \
    entry.asm -o entry.o
```

#### Step 2 - Compile C Kernel

```bash
gcc -m32 \
    -march=i386 \
    -g \
    -O0 \
    -ffreestanding \
    -fno-pie \
    -fno-stack-protector \
    -fno-asynchronous-unwind-tables \
    -c kernel.c \
    -o kernel.o
```

---

### GCC Options

| Option | Description |
|---|---|
| `-m32` | สร้างโปรแกรมสำหรับ x86 32-bit |
| `-march=i386` | กำหนด Target Instruction Set |
| `-g` | สร้าง Debug Information |
| `-O0` | ปิด Optimization ส่วนใหญ่เพื่อให้ง่ายต่อการ Debug |
| `-ffreestanding` | กำหนด Freestanding Environment |
| `-fno-pie` | ปิดการสร้าง Position Independent Executable Code |

---

### GCC Options (cont.)

| Option | Description |
|---|---|
| `-fno-stack-protector` | ปิด Stack Protector ที่ต้องอาศัย Runtime Support ซึ่ง Lab ยังไม่ได้เตรียม |
| `-fno-asynchronous-unwind-tables` | ลดข้อมูลสำหรับ Stack Unwinding |
| `-c` | Compile เป็น Object File โดยยังไม่ Link |


---

### Linking

```bash
ld -m elf_i386 \
    -T linker.ld \
    -o kernel.elf \
    entry.o kernel.o
```

---

### Step 4 - Convert ELF to Raw Binary


```bash
objcopy -O binary kernel.elf kernel.bin
```

| File | Purpose |
|---|---|
| `kernel.elf` | เก็บ Symbol และ Debug Information สำหรับ GDB |
| `kernel.bin` | Machine Code และข้อมูลที่ Bootloader โหลดเข้า RAM |

---

### Step 5 - Create Disk Image

- Stage 1

```bash
nasm -f bin stage1.asm -o stage1.bin
```

- Stage 2

```bash
nasm -f bin stage2.asm -o stage2.bin
```

- Combine

```bash
cat stage1.bin stage2.bin kernel.bin > disk.img

truncate -s 1440K disk.img
```

---

### Running

```bash
qemu-system-i386 -accel tcg -no-reboot -display none -monitor none -serial none -debugcon stdio -boot a -drive if=floppy,format=raw,readonly=on,file=disk.img
```

- OUTPUT

```
Stage 1 - reading sector 2
Lab 11 - kmain() in 32-bit C
Returning to Assembly
```

--- 

### ดูค่า Result

- Terminal 1
- หาตำแหน่ง result

```bash
nm kernel.elf | grep result
```
- จะได้ `000100a0 B result`

จากนั้น

- Terminal 2

```bash
qemu-system-i386 -accel tcg -no-reboot -display none \
  -monitor stdio -serial none -debugcon file:debug.log \
  -boot a -drive if=floppy,format=raw,readonly=on,file=disk.img
```

- พิมพ์คำสั่ง

```bash
x /1wx 0x000100a0
```

- จะได้ result `000100a0: 0x00000008`




