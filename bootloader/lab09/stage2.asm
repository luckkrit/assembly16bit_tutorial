bits 16
org 0x8000

    jmp short start

    db 'S2'

start:

    mov si, message

    call puts

    cli

.halt:

    hlt
    jmp .halt

%include "puts.inc"

message:

    db 'Stage 2 - running at 0x8000', 13, 10, 0

times 512-($-$$) db 0