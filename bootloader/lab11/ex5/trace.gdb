set pagination off
file build/kernel.elf
target remote 127.0.0.1:1237
hbreak *0x10000
hbreak *kmain
hbreak *after_c
continue
info registers cs eip esp
continue
info registers eip esp
x/1wx $esp
p/u result
continue
info registers eip esp
p/u result
