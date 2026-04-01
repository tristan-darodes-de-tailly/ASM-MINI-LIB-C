;
; EPITECH
; ASM
; MINILIBC
;

section	.text
global strpbrk
strpbrk:
	xor rcx, rcx
	xor r8, r8

.loop:
	mov	al, byte [rdi + rcx]
	cmp	al, 0
	je .ret_zero
	inc	rcx

.search:
	mov	r9, 0

.loop_sub:
	mov	r8b, byte [rsi + r9]
	cmp	r8b, 0
	je .loop
	cmp	al, r8b
	je .fend
	inc	r9
	jmp	.loop_sub

.fend:
	dec rcx
	add	rdi, rcx
	mov	rax, rdi
	jmp	.end

.zend:
	xor	rax, rax
	jmp	.end

.ret_zero:
	xor	eax, eax
	ret

.end:
    ret