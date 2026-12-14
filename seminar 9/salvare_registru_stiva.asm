section .bss
    rezultat resb 1

section .text
    global _start

_start:
    mov rax, 5              ; Valoarea initiala pe care vrem sa o pastram

    push rax                ; Salvam 5 pe stiva (RSP scade cu 8 octeti)
    mov rax, 9              ; Refolosim RAX pentru un calcul temporar
    sub rax, 7              ; RAX = 2 (rezultat temporar ignorat)
    pop rax                 ; Recuperam valoarea originala (5) de pe stiva!

    add rax, 3              ; 5 + 3 = 8
    add al, '0'             ; Conversie in caracter ASCII ('8')
    mov [rezultat], al

    ; Afisare in consola ("8") prin syscall
    mov rax, 1              ; sys_write (x86-64)
    mov rdi, 1              ; stdout
    mov rsi, rezultat
    mov rdx, 1
    syscall

    ; Terminare program
    mov rax, 60             ; sys_exit (x86-64)
    xor rdi, rdi
    syscall