;
; EPITECH
; ASM
; MINILIBC
;

section	.text
global strncmp
strncmp:
	xor	rcx, rcx
	xor	rax, rax
	xor	r8, r8

.loop:
	mov	al, byte [rdi + rcx]
	mov	r8b, byte [rsi + rcx]
	cmp	rcx, rdx
	je	.ret_zero
	cmp	r8, 0
	je	.fend
	cmp	al, r8b
	jne	.fend
	cmp	rax, 0
	je	.fend
	inc	rcx
	jmp	.loop

.ret_zero:
	mov	eax, 0
	ret

.fend:
	sub	al, r8b
	movsx rax, al
	jmp	.end

.end:
    ret