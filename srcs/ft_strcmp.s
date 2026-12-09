section .text
	global ft_strcmp

ft_strcmp:
	xor rax, rax

.loop:	
	mov al, [rdi]
	cmp al, [rsi]
	jne .diff

	cmp al, 0
	je .done

	inc rdi
	inc rsi
	jmp .loop

.diff:
	movzx eax, byte [rdi]
	movzx ecx, byte [rsi]
	sub eax, ecx
	
.done:
	ret