; Exemplul 3 - Bucla cu ECX si LOOP
; Aduna valoarea 2 de patru ori. ECX controleaza numarul de iteratii, iar EAX pastreaza suma.
; Iesire asteptata: 8

section .bss
    rezultat resb 1

section .text
    global _start

_start:
    xor eax, eax
    mov ecx, 4

bucla:
    add eax, 2          ; EAX = 8 la finalul buclei
    loop bucla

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
