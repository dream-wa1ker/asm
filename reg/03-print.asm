; store a string in .rodata and print it out;

section .rodata
    ; define a string msg
    ; the string lives in address msg
    msg: db "#include <stdio.h>", 10, 10, "int main(void) {", 10, "    puts(", 34, "Hello World", 34, ");", 10, "}", 10
    ; msg_len is a name, and $ is the current address;
    ; length of the string is current addr - addr of the string
    ; assign it to msg_len
    msg_len equ $ - msg

; define the executable section

section .text
global _start
_start:
    ; write syscall : set syscall rax 1; write(int fd, void *buffer, size_t bytes)
    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, msg_len
    syscall

    ; exit
    mov rax, 60
    mov rdi, 0
    syscall
