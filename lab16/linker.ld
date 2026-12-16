OUTPUT_FORMAT(elf32-i386)
ENTRY(_start)
SECTIONS
{
    /* All offsets are relative to segment 0x1000. */
    . = 0;
    .text : { KEEP(*(.text.entry)) *(.text*) }
    .rodata : { *(.rodata*) }
    .data : { *(.data*) }
    ASSERT(_start == 0, "entry must be at offset zero")
    ASSERT(. <= 8192, "kernel exceeds 16 sectors")
    .bss (NOLOAD) : {
        bss_start = .;
        *(.bss*) *(COMMON)
        bss_end = .;
    }
    ASSERT(. <= 0xC000, "leave space for stack")
    /DISCARD/ : { *(.comment) *(.eh_frame*) *(.note*) }
}
