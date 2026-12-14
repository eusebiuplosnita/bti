; Exemplul 5 - Comparare si salt conditionat: CMP si JG
; Determina valoarea mai mare dintre 6 si 9.
; Iesire asteptata: 9

section .bss
    rezultat resb 1

section .text
    global _start

_start:
    mov eax, 6
    mov ebx, 9
    cmp eax, ebx
    jg primul_mai_mare
    mov eax, ebx

primul_mai_mare:
    add al, '0'
    mov [rezultat], al

    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, rezultat
    mov edx, 1
    int 0x80

    mov eax, 1          ; sys_exit
    xor ebx, ebx
    int 0x80
