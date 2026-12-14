section .bss
    pereche resb 2          ; Rezervam 2 octeti pentru afisare

section .text
    global _start

_start:
    mov eax, 'A'            ; EAX = 'A'
    mov ebx, 'B'            ; EBX = 'B'

    push eax                ; Punem 'A' pe stiva (baza)
    push ebx                ; Punem 'B' peste 'A' (varful stivei)

    pop eax                 ; Extragem varful stivei ('B') in EAX
    pop ebx                 ; Extragem urmatorul element ('A') in EBX

    mov [pereche], al       ; 'B'
    mov [pereche+1], bl     ; 'A'

    ; Afisare in consola ("BA")
    mov eax, 4              ; sys_write
    mov ebx, 1              ; stdout
    mov ecx, pereche
    mov edx, 2
    int 0x80

    mov eax, 1              ; sys_exit
    xor ebx, ebx
    int 0x80