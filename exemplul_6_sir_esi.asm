; Exemplul 6 - Parcurgerea si modificarea unui sir cu ESI
; Parcurge sirul "salut" si transforma fiecare litera mica in majuscula.
; Iesire asteptata: SALUT

section .data
    text db 'salut', 10

section .text
    global _start

_start:
    mov esi, text
    mov ecx, 5

bucla_majuscule:
    mov al, [esi]
    sub al, 32
    mov [esi], al
    inc esi
    loop bucla_majuscule

    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, text
    mov edx, 6
    int 0x80

    mov eax, 1          ; sys_exit
    xor ebx, ebx
    int 0x80
