CFLAGS = -m16 -march=i386 -Os -g -ffreestanding -fno-pie -fno-pic \
         -fno-stack-protector -fno-asynchronous-unwind-tables -Wall -Wextra
QEMU = qemu-system-i386 -drive file=build/disk.img,format=raw,if=floppy,readonly=on -boot a

.PHONY: all run clean screen
all: build/disk.img

build:
	mkdir -p build

build/boot.bin: boot.asm | build
	nasm -f bin $< -o $@
	test "$$(stat -c%s $@)" = 512

build/entry.o: entry.asm | build
	nasm -f elf32 -g -F dwarf $< -o $@

build/kernel.o: kernel.c | build
	gcc $(CFLAGS) -c $< -o $@

build/kernel.elf: build/entry.o build/kernel.o linker.ld
	ld -m elf_i386 -T linker.ld -Map build/kernel.map -o $@ build/entry.o build/kernel.o

build/kernel.bin: build/kernel.elf
	objcopy -O binary $< $@
	test "$$(stat -c%s $@)" -le 8192

build/disk.img: build/boot.bin build/kernel.bin
	cat $^ > $@
	truncate -s 1474560 $@

run: all
	$(QEMU) -display none -serial mon:stdio

screen: all
	$(QEMU) -display curses -monitor none -serial file:build/com1.log

clean:
	rm -rf build
