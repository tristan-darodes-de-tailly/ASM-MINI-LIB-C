;
; ASM
; EPITECH
; MINILIBC
;

section .text
global strrchr

strrchr:
    xor rax, rax ; init le compteur de la string à 0

.find_length:
    cmp byte [rdi + rax], 0 ; on vérifie si on arrive au \0
    je .reverse_search ; si on arrive à fin alors on va faire la recherche par le derrière
    inc rax ; inc rax de 1
    jmp .find_length ; on on revient au début de la boucle

.reverse_search:
    cmp sil, 0 ; on vérfie si le cara recherché sil est = à \0
    je .found ; si les deux sont égaux on va à .found
    test rax, rax ; on check si rax le compteur est 0 et donc à la début de la str
    jz .return_null ; si rax = 0 ca veux dire cara pas trouvé donc on ret null
    dec rax ; on décrémente rax de -1
    cmp byte [rdi + rax], sil ; on compare la chaine à l'endroit obtenue avec rax à sil pour voir si les deux sont égaux 
    je .found ; si cara trouvé alors on va .found
    jmp .reverse_search ; on retourne au début de la boucle

.found:
    lea rax, [rdi + rax] ; on met dans rax le cara trouvé
    ret ; et on ret rax

.return_null:
    xor rax, rax ; on a pas trouvé de cara donc on va remet rax à 0
    ret ; et on ret rax qui a la valeur de null
