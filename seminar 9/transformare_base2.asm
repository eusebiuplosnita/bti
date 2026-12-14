section .bss
    buffer resb 64          ; Buffer pentru cifrele binare rezultate

section .text
    global _start

_start:
    mov rax, 13             ; Numarul de transformat in baza 2 (13 = 1101b)
    xor rcx, rcx            ; Contor pentru numarul de biti pusi pe stiva (RCX = 0)
    mov rbx, 2              ; Impartitorul pentru baza 2

imparte_la_2:
    xor rdx, rdx            ; Curatam RDX inainte de DIV (dividendul este RDX:RAX)
    div rbx                 ; RAX = catul, RDX = restul (0 sau 1)
    add dl, '0'             ; Convertim restul (0 sau 1) in caracter ASCII ('0' sau '1')
    push rdx                ; Punem caracterul pe stiva
    inc rcx                 ; Incrementam numarul de biti salvati pe stiva
    test rax, rax           ; Verificam daca catul RAX a ajuns la 0
    jnz imparte_la_2        ; Daca RAX != 0, continuam impartirea

    ; Extragem bitii de pe stiva in ordine inversa (LIFO) si ii scriem in buffer
    mov rdi, buffer         ; RDI indica pozitia curenta in buffer

scoate_din_stiva:
    pop rax                 ; Scoatem ultimul rest salvat ('1' sau '0')
    mov [rdi], al           ; Scriem caracterul in buffer
    inc rdi                 ; Avansam in buffer
    dec rcx                 ; Decrementam contorul de biti
    jnz scoate_din_stiva    ; Repetam pana scoatem toti bitii

    ; Adaugam newline ('\n') la final pentru o afisare curata
    mov byte [rdi], 10

    ; Calculam lungimea sirului de afisat: (rdi - buffer) + 1
    mov rdx, rdi
    sub rdx, buffer
    inc rdx

    ; Afisare in consola prin syscall (sys_write = 1)
    mov rax, 1
    mov rdi, 1              ; stdout
    mov rsi, buffer         ; adresa sirului binar
    syscall

    ; Terminare program prin syscall (sys_exit = 60)
    mov rax, 60
    xor rdi, rdi
    syscall