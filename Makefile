SHELL := /bin/bash
.PHONY: all start stop check run
all: build/disk.img

build/lab.elf: boot.asm main.asm linker.ld $(wildcard examples/*.asm)
	mkdir -p build
	nasm -f elf32 -g -F dwarf boot.asm -o build/boot.o
	ld -m elf_i386 -T linker.ld build/boot.o -o $@

build/disk.img: build/lab.elf
	objcopy -O binary $< $@
	test "$$(wc -c < $@)" = 512
	truncate -s 1440K $@

start: all
	qemu-system-i386 -accel tcg -display none -monitor none -serial none -boot a -drive file=build/disk.img,if=floppy,format=raw,snapshot=on -S -gdb tcp:127.0.0.1:1234 -name asm16-lesson -daemonize -pidfile build/qemu.pid

stop:
	@if test -s build/qemu.pid; then p=$$(cat build/qemu.pid); if grep -aqx 'asm16-lesson' < <(tr '\0' '\n' < /proc/$$p/cmdline); then kill "$$p"; fi; rm -f build/qemu.pid; fi

check: all
	readelf --debug-dump=decodedline build/lab.elf
	ndisasm -b16 -o0x7c00 build/disk.img | head -22

run: build/disk.img
	qemu-system-i386 \
		-accel tcg \
		-display curses \
		-monitor none \
		-serial none \
		-boot a \
		-drive file=build/disk.img,if=floppy,format=raw,snapshot=on \
		-S -gdb tcp:127.0.0.1:1234