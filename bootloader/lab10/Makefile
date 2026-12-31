.PHONY: all run missing debug check clean
all: build/disk.img
build/%.bin: %.asm puts.inc
	mkdir -p build
	nasm -f bin $< -o $@ -l build/$*.lst
	test "$$(wc -c < $@)" = 512

build/disk.img: build/stage1.bin build/stage2.bin
	cat $^ > $@
	truncate -s 1440K $@

build/missing.img: build/stage1.bin
	cp $< $@
	truncate -s 1440K $@

QEMU = qemu-system-i386 -accel tcg -no-reboot -display none -serial none -monitor none -debugcon stdio -boot a -drive if=floppy,format=raw,readonly=on,file=$<
run: build/disk.img
	$(QEMU)
missing: build/missing.img
	$(QEMU)
debug: build/disk.img
	$(QEMU) -S -gdb tcp:127.0.0.1:1236
check: build/disk.img
	od -Ax -tx1 -j510 -N6 $<
	ndisasm -b16 -o0x7c00 build/stage1.bin | head -32
clean:
	rm -f build/stage1.bin build/stage2.bin build/stage1.lst build/stage2.lst build/disk.img build/missing.img
