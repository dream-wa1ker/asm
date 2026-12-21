; write a program that adds two numbers 7 and 5 and exits with the sum;

section .text
global _start
_start:
    ; move into rax 7
    mov rax, 7
    ; move into rdi 5
    mov rdi, 5
    ; rdi = rdi + rax = 12
    add rdi, rax
    ; set syscall number in rax
    mov rax, 60
    ; perform the syscall
    syscall
