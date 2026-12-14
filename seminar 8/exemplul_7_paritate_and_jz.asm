; Exemplul 7 - Testarea paritatii cu AND si JZ
; Verifica daca numarul 14 este par sau impar.
; Iesire asteptata: PAR

section .data
    mesaj_par db 'PAR', 10
    mesaj_impar db 'IMPAR', 10

section .text
    global _start

_start:
    mov eax, 14
    and eax, 1
    jz este_par

    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, mesaj_impar
    mov edx, 6
    int 0x80
    jmp terminare

este_par:
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, mesaj_par
    mov edx, 4
    int 0x80

terminare:
    mov eax, 1          ; sys_exit
    xor ebx, ebx
    int 0x80
