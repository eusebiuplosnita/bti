; Exemplul 1 - Operatii aritmetice: MOV, ADD, SUB si INC
; Calculeaza (4 + 3) - 2 + 1 = 6 si afiseaza rezultatul.
; Iesire asteptata: 6

section .bss
    rezultat resb 1

section .text
    global _start

_start:
    mov eax, 4
    mov ebx, 3
    add eax, ebx        ; EAX = 7
    sub eax, 2          ; EAX = 5
    inc eax             ; EAX = 6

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
