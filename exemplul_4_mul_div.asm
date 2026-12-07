; Exemplul 4 - Inmultire si impartire: MUL si DIV
; Calculeaza (3 * 6) / 4. Afiseaza catul si restul separate prin spatiu.
; Iesire asteptata: 4 2

section .bss
    rezultat resb 3

section .text
    global _start

_start:
    mov eax, 3
    mov ebx, 6
    mul ebx                     ; EDX:EAX = 18

    xor edx, edx
    mov ecx, 4
    div ecx                     ; EAX = 4 (cat), EDX = 2 (rest)

    add al, '0'
    add dl, '0'
    mov [rezultat], al
    mov byte [rezultat+1], ' '
    mov [rezultat+2], dl

    mov eax, 4                  ; sys_write
    mov ebx, 1                  ; stdout
    mov ecx, rezultat
    mov edx, 3
    int 0x80

    mov eax, 1                  ; sys_exit
    xor ebx, ebx
    int 0x80
