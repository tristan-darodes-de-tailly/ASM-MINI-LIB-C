;
; EPITECH
; ASM
; MINILIBC
;

section .text
global memmove
memmove:
    push rbp ; on sauvegarde l ancienne base pointée pour la restauration à la fin
    mov rbp, rsp
    mov rax, rdi ; on prépare rax pour ret la dest à la fin
	cmp rsi, rdi ; ici on cmp les deux adresses pour savoir dans quel sens on va faire le remplaçage
    je .end ; si c'est pareil on s'arrète ici on on jmp à .end
    cmp rsi, rdi ; ici on cmp les deux adresses pour savoir dans quel sens on va faire le remplaçage 
    ja .copy_forward ; si src est plus grand on commence par devant
    lea rsi, [rsi + rdx - 1] ; la c'est si src est < à dest ducoup on fait en sorte que rsi soit sur le dernier octet de src
    lea rdi, [rdi + rdx - 1]  ; ducoup on fait en sorte que rdi soit sur le dernier octet de dest
    std ; cela permet de faire en sorte que les opérations sur des str inc de 1 les registres (r)si et (r)di de 1
    jmp .copy_loop ; on jmp à .copy_loop

.copy_forward:
    cld ; on supprime ce que fait std(j'explique en haut cld) pour la copie de devant

.copy_loop:
    cmp rdx, 0 ; on vérif si rdx arrive à \0
    je .end ; si oui on va à \0
    dec rdx ; on fait -1 à rdx
    movsb ; on ajuste les registres (r)si et (r)di en fonction de si on va de l'avant ou de l'arrière
    jmp .copy_loop ; on continue tant que tout n'a pas été copié

.end:
    mov rsp, rbp ; on restaure rsp à son état d'avant
    pop rbp ; on redonne la valeur de base à rbp
    ret ; ret rax qui contient dest
