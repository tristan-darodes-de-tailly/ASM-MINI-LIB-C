;
; ASM
; EPITECH
; MINILIBC
;

section .text
global strlen

strlen:
    xor rax, rax    ; rax = 0

.loop:
    cmp byte [rdi + rax], 0 ; cmp entre les byre rdi = str a la pos rax et 0 = \0
    je .end ; condition de sortie en gros jump end si la comparaison est vrai
    inc rax ; incrémentation de 1
    jmp .loop ; la boucle

.end:
    ret ; le return
