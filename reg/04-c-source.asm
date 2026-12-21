; make use of the syscalls to write a small C program

section .rodata

msg: db "#include <stdio.h>", 10, "int main(void) {", 10, "    puts(", 34, "Hello World, This C was written by assembly", 34, ");", 10, "    return 0;", 10, "}", 10
msg_len equ $ - msg

filename: db "new.c", 0
; executable section
section .text
global _start
_start:
    ; open(const char *name, int flags, mode_t mode);
    ; syscall number 2
    ; O_TRUNC | O_WRONLY | O_CREAT = 577
    ; returns fd
    mov rax, 2
    mov rdi, filename
    mov rsi, 577
    mov rdx, 0o644
    syscall

    ; now rax has the file descriptor; case it succeeds;
    ; write(int fd, void *buffer, size_t len);
    ; syscall number 1
    ; mov rax to rdi
    mov rdi, rax
    mov rax, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    ; close(int fd);
    ; syscall number 3
    mov rax, 3
    ; rdi already has the fd
    syscall

    
    ; exit syscall : exit(int code);
    ; syscall number 60
    mov rax, 60
    mov rdi, 0
    syscall
