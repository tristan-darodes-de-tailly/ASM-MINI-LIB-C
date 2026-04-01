;
; EPITECH
; ASM
; MINILIBC
;

section .text
global memset

memset:
    xor rcx, rcx ; init rcx à 0
    mov rax, rdi ; met le pointeur de rdi dans rax

.loop:
    cmp rcx, rdx ; compare rcx et rdx
    je  .end ; on va a .end
    mov byte [rax + rcx], sil
    inc rcx
    jmp .loop

.end:
    ret
