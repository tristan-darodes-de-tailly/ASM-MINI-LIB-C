;
; EPITECH
; ASM
; MINILIBC
;

section .text
global strcasecmp

strcasecmp:
    xor rax, rax ; init rax à null
    xor rcx, rcx ; init rcx à null aussi

.compare_loop:
    mov bl, [rdi + rcx] ; on met le caractere de la première str dans bl
    mov bh, [rsi + rcx] ; on met le caractere de la seconde str dans bh
    cmp bl, 'A' ; Convertit les caractères majuscules en minuscules si nécessaire
    jl .not_upper_rdi
    cmp bl, 'Z'
    jg .not_upper_rdi
    add bl, 32

.not_upper_rdi:
    cmp bh, 'A'
    jl .not_upper_rsi
    cmp bh, 'Z'
    jg .not_upper_rsi
    add bh, 32

.not_upper_rsi:
    cmp bl, bh ; Compare les caractères une fois transformé
    jne .diff_found ; on jmp si on trouve une différence
    test bl, bl ; vérif si on atteind la fin de la str
    je .end ; si oui on va à .end
    inc rcx ; on ajoute 1 à rcx
    jmp .compare_loop ; on re-va à compare_loop

.diff_found:
    sub bl, bh ; si y a une diff on calcul la diff
    movsx rax, bl ; on met le res dans rax
    ret ; on ret rax 

.end:
    xor rax, rax ; si les 2 str sont pareils on met rax à 0 pour ret 0
    ret ; on ret rax
