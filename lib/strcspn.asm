;
; ASM
; EPITECH
; MINILIBC
;

section .text
global strcspn

strcspn:
    xor rcx, rcx
    xor r8, r8

.loop:
    mov al, byte [rdi + rcx]
    cmp al, 0
    je .zend
    inc rcx

.search:
    xor r9, r9

.loop_sub:
    mov r8b, byte [rsi + r9]
    cmp r8b, 0
    je .loop
    cmp al, r8b
    je .fend
    inc r9
    jmp .loop_sub

.fend:
    sub rcx, 1
    mov rax, rcx
    jmp .end

.end:
    ret

.zend:
    mov rax, rcx
    jmp .end