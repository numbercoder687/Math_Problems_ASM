section .data
    dividend    dd 100      ; Numerator
    divisor     dd 7        ; Denominator

section .text
    global _start

_start:
    ; Load dividend into EAX
    mov eax, [dividend]     ; EAX = dividend

    ; Clear EDX before division
    xor edx, edx            ; EDX = 0

    ; Load divisor into EBX
    mov ebx, [divisor]      ; EBX = divisor

    ; Perform division: EAX / EBX
    div ebx                 ; EAX = quotient, EDX = remainder

    ; Store results
    mov ecx, eax            ; ECX = quotient
    mov edx, edx            ; EDX = remainder (already there)

    ; Exit syscall
    mov eax, 1              ; syscall: exit
    xor ebx, ebx            ; status: 0
    int 0x80                ; invoke syscall