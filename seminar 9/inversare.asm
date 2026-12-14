section .bss
    invers resb 3

section .text
    global _start

_start:
    ; Punem pe stiva caracterele 'A', 'B', 'C'
    push 'A'                ; 'A' intra primul
    push 'B'                ; 'B' intra al doilea
    push 'C'                ; 'C' este in varful stivei

    ; Le extragem in ordine inversa
    pop rax                 ; RAX primeste 'C'
    mov [invers], al

    pop rax                 ; RAX primeste 'B'
    mov [invers+1], al

    pop rax                 ; RAX primeste 'A'
    mov [invers+2], al

    ; Afisare in consola ("CBA") prin syscall
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    mov rsi, invers
    mov rdx, 3
    syscall

    ; Terminare program
    mov rax, 60             ; sys_exit
    xor rdi, rdi
    syscall