;
; EPITECH
; ASM
; MINILIBC
;

section .text
global strstr

strstr:
    xor rax, rax
    cmp byte [rsi], 0
    je .found

.loop:
    cmp byte [rdi + rax], 0
    je .not_found
    mov rcx, rax

.search:
    mov rbx, 0

.compare:
    cmp byte [rsi + rbx], 0
    je .found
    mov rdx, 0
    add rdx, rcx 
    add rdx, rbx
    mov r8b, byte [rdi + rdx]
    mov r9b, byte [rsi + rbx]
    cmp r8b, r9b
    jne .increment_loop
    inc rbx
    jmp .compare

.increment_loop:
    inc rax
    jmp .loop

.found:
    lea rax, [rdi + rcx]
    ret

.not_found:
    mov rax, 0
    ret
