OUTPUT_FORMAT(elf32-i386)
ENTRY(_start)
PHDRS { code PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
    . = 0x10000;
    .text : { KEEP(*(.entry)) *(.text*) } :code
    .rodata : { *(.rodata*) }
    . = ALIGN(16);
    .data : { *(.data*) } :data
    .bss (NOLOAD) : {
        __bss_start = .;
        *(.bss*) *(COMMON)
        __bss_end = .;
    } :data
    ASSERT(_start == 0x10000, "Wrong kernel entry")
    ASSERT(. <= 0x11000, "Kernel exceeds the lab's 4 KiB budget")
    /DISCARD/ : { *(.comment) *(.eh_frame*) *(.note*) }
}
