BITS 64

section .text
global _start

_start:
    mov rdx, 11         ; rdx = 11
    mov rax, 19         ; rax = 19
    add rax, rdx        ; rax = 19 + 11 = 30	
    mov rdi, rax        ; rdi = valor de retorno (código de saída)
    mov rax, 60         ; syscall número 60 = sys_exit
    syscall             ; chamada de sistema

