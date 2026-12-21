; this is a comment in nasm assembly
; i am using intel syntax no prefix


; the executable section
section .text
global _start

_start:
    mov rax, 60
    mov rdi, 42
    syscall
