;
; EPITECH
; ASM
; MINILIBC
;

section .text
global strcmp
strcmp:
    xor rax, rax ; init rax à 0
.loop:
    movzx r8d, byte [rsi + rax]
    movzx eax, byte [rdi + rax]
    cmp eax, r8d
    jne .compare_done
    test eax, eax
    je .end
    inc rax
    jmp .loop

.compare_done:
    sub eax, r8d
    jmp .end

.end:
    ret
