; comment
%define MAX_COUNT 10
section .data
    message db "Hello, World!", 0x0A, 0
    length  equ $ - message
    number  dd 29
    ratio   dq 3.14

section .bss
    buffer  resb 64

section .text
    global _start

extern printf

square:
    push rbp
    mov  rbp, rsp
    mov  eax, edi
    imul eax, eax
    pop  rbp
    ret

_start:
    mov  rax, 1             ; sys_write
    mov  rdi, 1
    lea  rsi, [message]
    mov  rdx, length
    syscall

    xor  rcx, rcx
.loop:
    inc  rcx
    cmp  rcx, MAX_COUNT
    jl   .loop
    call square
    mov  byte [buffer + 1], 0b1010
    mov  rax, 60
    xor  rdi, rdi
    syscall
