OUTPUT_FORMAT(elf32-i386)
ENTRY(entry)
SECTIONS {
  . = 0x7c00;
  .text : { *(.text) }
  ASSERT(SIZEOF(.text) == 512, "Boot sector must be 512 bytes")
}
