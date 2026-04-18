section .data
    msg_usage db "Usage: ./counter <file>", 10
    msg_usage_len equ $ - msg_usage

    msg_result db "File size: ", 0
    newline db 10

section .bss
    buffer resb 1024

section .text
    global _start

_start:
    mov rax, [rsp]
    cmp rax, 2
    jl usage

    mov rdi, [rsp + 16]

    mov rax, 2
    mov rsi, 0
    syscall
    cmp rax, 0
    js exit

    mov r12, rax
    xor rbx, rbx

read_loop:
    mov rax, 0
    mov rdi, r12
    mov rsi, buffer
    mov rdx, 1024
    syscall

    cmp rax, 0
    jle done

    add rbx, rax
    jmp read_loop

done:
    mov rax, 3
    mov rdi, r12
    syscall

    mov rdi, msg_result
    call print_string

    mov rdi, rbx
    call print_hex

    mov rdi, newline
    call print_string

exit:
    mov rax, 60
    xor rdi, rdi
    syscall

usage:
    mov rax, 1
    mov rdi, 1
    mov rsi, msg_usage
    mov rdx, msg_usage_len
    syscall
    jmp exit

print_string:
    push rdi
    mov rcx, rdi

.len:
    cmp byte [rcx], 0
    je .done
    inc rcx
    jmp .len

.done:
    mov rdx, rcx
    sub rdx, rdi

    mov rax, 1
    mov rsi, rdi
    mov rdi, 1
    syscall

    pop rdi
    ret

print_hex:
    mov rcx, 16
    lea rsi, [rsp-32]
    mov rbx, rsi

.loop:
    mov rax, rdi
    and rax, 0xF

    cmp rax, 10
    jl .digit
    add rax, 55
    jmp .store

.digit:
    add rax, '0'

.store:
    dec rsi
    mov [rsi], al

    shr rdi, 4
    loop .loop

    mov rdx, rbx
    sub rdx, rsi

    mov rax, 1
    mov rdi, 1
    syscall
    ret