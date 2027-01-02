.PHONY: all run debug check clean missing
.DELETE_ON_ERROR:
all: build/disk.img
build:
	mkdir -p build
build/%.bin: %.asm puts.inc | build
	nasm -f bin $< -o $@
	test "$$(wc -c < $@)" = 512
build/entry.o: entry.asm | build
	nasm -f elf32 -g -F dwarf $< -o $@
build/kernel.o: kernel.c | build
	gcc -m32 -march=i386 -g -O0 -Wall -Wextra -ffreestanding -fno-pie -fno-stack-protector -fno-asynchronous-unwind-tables -c $< -o $@
build/kernel.elf: build/entry.o build/kernel.o linker.ld
	ld -m elf_i386 -T linker.ld -o $@ build/entry.o build/kernel.o
build/kernel.bin: build/kernel.elf
	objcopy -O binary $< $@
	test "$$(wc -c < $@)" -le 4096
build/disk.img: build/stage1.bin build/stage2.bin build/kernel.bin
	cat $^ > $@
	truncate -s 1440K $@
build/missing.img: build/stage1.bin build/stage2.bin
	cat $^ > $@
	truncate -s 1440K $@
QEMU = qemu-system-i386 -accel tcg -no-reboot -display none -monitor none -serial none -debugcon stdio -boot a -drive if=floppy,format=raw,readonly=on,file=$<
run: build/disk.img
	$(QEMU)
missing: build/missing.img
	$(QEMU)
debug: build/disk.img
	$(QEMU) -S -gdb tcp:127.0.0.1:1237
check: build/disk.img
	nm -n build/kernel.elf
	od -Ax -tx1 -j1024 -N6 $<
	wc -c build/*.bin
clean:
	rm -f build/*.bin build/*.img build/kernel.elf build/entry.o build/kernel.o
