set pagination off
target remote 127.0.0.1:1236
hbreak *0x8012
hbreak *0x8026
hbreak *0x804a

continue
printf "\n=== Before LGDT (0x8012) ===\n"
printf "CR0.PE : %d\n", ($cr0 & 1)
printf "CS     : %04x\n", $cs
printf "DS     : %04x\n", $ds
printf "SS     : %04x\n", $ss
printf "ESP    : %08x\n", $esp

continue
set architecture i386
printf "\n=== After Far Jump (0x8026) ===\n"
printf "CR0.PE : %d\n", ($cr0 & 1)
printf "CS     : %04x\n", $cs
printf "DS     : %04x\n", $ds
printf "SS     : %04x\n", $ss
printf "ESP    : %08x\n", $esp

continue
printf "\n=== Before HLT (0x804a) ===\n"
printf "IP     : %04x\n", $eip
printf "CR0.PE : %d\n", ($cr0 & 1)
printf "CS     : %04x\n", $cs
printf "DS     : %04x\n", $ds
printf "SS     : %04x\n", $ss
printf "ESP    : %08x\n", $esp
printf "EBX    : %08x\n", $ebx


x/1wx 0x8fffc