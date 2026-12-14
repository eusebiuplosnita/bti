; Exemplul 2 - Sub-registrii AL si AH
; Construieste sirul "OK" folosind cei doi octeti inferiori ai lui EAX.
; Iesire asteptata: OK

section .bss
    mesaj resb 2

section .text
    global _start

_start:
    xor eax, eax
    mov al, 'O'
    mov ah, 'K'
    mov [mesaj], ax

    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, mesaj
    mov edx, 2
    int 0x80

    mov eax, 1          ; sys_exit
    xor ebx, ebx
    int 0x80
