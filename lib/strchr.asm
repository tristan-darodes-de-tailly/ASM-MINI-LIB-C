;
; ASM
; EPITECH
; MINILIBC
;

section	.text
global strchr
strchr:
	xor	rax, rax ; Initialise rax à 0.

.loop:	
	cmp	byte [rdi], sil ; Compare le caractère actuel pointé par rdi avec le caractère recherché stocké dans sil, qui est le 8 bits inférieurs de rsi
	je	.found ; Si cara sont égaux, jump a .found.
	cmp	byte [rdi], 0 ; vérifie si le cara = 0(\0) pour vérifier s'il s'agit de la fin de la chaine
	je	.nothing ; Si le car = 0(\0) alors jump à nothing
	inc	rdi ; +1 à rdi
	jmp	.loop ; rapelle loop

.found:
	mov	rax, rdi ; met rdi dans rax pour le return
	jmp	.end ; on va à end

.nothing:
	mov	rax, 0 ; met rax à 0 pour eturn le fait que le cara à pas été trouvé
	jmp .end ; on va à end

.end:
	ret ; return rax
