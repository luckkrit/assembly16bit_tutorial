
mov ax, 75

cmp ax, 80
jae grade_a

cmp ax, 70
jae grade_b

cmp ax, 60
jae grade_c

cmp ax, 50
jae grade_d

mov bl, 'F'
jmp done

grade_a:
    mov bl, 'A'
    jmp done

grade_b:
    mov bl, 'B'
    jmp done

grade_c:
    mov bl, 'C'
    jmp done

grade_d:
    mov bl, 'D'

done:
    nop