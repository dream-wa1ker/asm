; to write an if else ladder,
; check the result of subtraction,
; check the result of addition,
; match the respective branchs, jump to them, and execute the instructions.

;==================================================================================
; lea, add, sub, mov, cmp, je, jne


section .rodata
    add_msg: db "Addition comparision was successfull", 10
    add_len equ $ - add_msg

    sub_msg: db "Subtraction comparision was successfull", 10
    sub_len equ $ - sub_msg

    msg: db "None of the comparision were successfull", 10
    msg_len equ $ - msg


section .text
global _start
_start:

    ; load values
    mov r8d, 10
    mov r9d, 5

    ; add
    mov edi, r8d
    add edi, r9d
    cmp edi, 10
    ; try changing the values
    ; jump if equal, eflags set, if ZF = 1; je jumps
    je .print_add

    ; sub
    mov edi, r8d
    sub edi, r9d
    cmp edi, 5
    ; if not equal, print msg
    jne .print_msg

    ; if equals, print sub
    jmp .print_sub


.print_add:
    ; [rel add_msg] or [rel + add_msg], both works
    lea rsi, [rel add_msg]
    mov rdx, add_len
    jmp .print

.print_sub:
    lea rsi, [rel sub_msg]
    mov rdx, sub_len
    jmp .print

.print_msg:
    lea rsi, [rel msg]
    mov rdx, msg_len
    jmp .print

.print:
    mov rax, 1
    mov rdi, 1
    syscall
    ; always exit after print
    jmp .exit

.exit:
    mov rax, 60
    mov rdi, 0
    syscall
