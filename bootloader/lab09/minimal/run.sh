#!/usr/bin/env bash
set -euo pipefail

# compile
nasm -f bin 01_minimal_boot.asm -o boot.bin || { echo "nasm failed!" >&2; exit 1; }

# check size
size=$(wc -c < boot.bin)
echo "boot.bin size: $size bytes"
if [ "$size" -ne 512 ]; then
    echo "Error: boot.bin must be exactly 512 bytes (got $size)" >&2
    exit 1
fi

# create disk image
cp boot.bin disk.img
truncate -s 1440K disk.img

# run on QEMU
qemu-system-i386 \
    -drive file=disk.img,format=raw,if=floppy \
    -boot a \
    -display curses