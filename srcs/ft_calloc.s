extern __errno_location
extern malloc


section .text
global ft_calloc

ft_calloc:
        push rbx
        push r12
        mov rbx, rsi

        test rbx, rbx
        jz .zero_size

        mov rax, -1
        xor edx, edx
        div rbx
        cmp rdi, rax
        ja .overflow

        mov rax, rdi
        imul rax, rsi
        mov rdi, rax
        mov r12, rax
        call malloc

        test rax, rax
        jz .error

        mov rdi, rax
        xor edx, edx
        mov rcx, r12

.loop:
        test rcx, rcx
        jz .done

        mov byte [rdi], dl
        inc rdi
        dec rcx
        jmp .loop

.done:
        pop r12
        pop rbx
        ret

.zero_size:
        xor edi, edi            ; malloc(0)
        call malloc
        pop r12
        pop rbx
        ret

.overflow:
        call __errno_location wrt ..plt
        mov dword [rax], 12
        xor eax, eax

.error:
        pop r12
        pop rbx
        ret


; void *ft_calloc(size_t count, size_t size)
; allocates mem for an array of n elements of size bytes.
; returns a pointer to the allocated memory
; memory is set to 0
