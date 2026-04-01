;
; EPITECH
; ASM
; MINILIBC
;

section	.text
global memcpy
memcpy:
	xor	rcx, rcx
	mov	rax, rdi
.loop:
	cmp	rcx, rdx
	je .end
	mov	bl, byte [rsi + rcx]
	mov	byte [rax + rcx], bl
	inc	rcx
	jmp	.loop

.end:
    ret