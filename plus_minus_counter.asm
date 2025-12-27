; this program reads characters from the standard input
; stream until the end of the first line and counts how
; many times the characters + and - occur in that line;
; all other characters are ignored. after the end of
; the line input, the program multiplies the number of
; + and - and prints that many asterisks

global _start

section .data
star        db      "*"
star_len    equ     $-star

new_line    db      10
nl_len      equ     $-new_line

section .bss
char        resb    1
char_len    equ     $-char

section .text
_start:
    xor     edi, edi
    xor     esi, esi
mainlp:
    mov     eax, 3          ; read call
    mov     ebx, 0          ; standart input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1          ; we check the input
    jne     count_symbols   ;  result for errors

    mov     al, [char]

    cmp     al, 10          ; new line check
    je      count_symbols
    cmp     al, "+"         ; we search pluses
    je      count_plus
    cmp     al, "-"         ; we search minuses
    je      count_minus

    jmp     mainlp

count_plus:
    inc     edi
    jmp     mainlp

count_minus:
    inc     esi
    jmp     mainlp

count_symbols:
    cmp     edi, 0          ; we check the the count
    je      qmainlp         ;  of - or + is greater
    cmp     esi, 0          ;  than 0
    je      qmainlp

    mov     eax, edi
	mul     esi

	mov     edi, eax        ; edi stores the number
                            ;  of asterisks
    mov     ebx, 1          ; standart output
    mov     ecx, star
    mov     edx, star_len
lp:	mov     eax, 4          ; write call
    int     80h
    dec     edi
    jnz     lp

    mov     ecx, new_line   ; we add a new line
    mov     edx, nl_len     ;  at the end
    mov     eax, 4          ; write call
    int     80h

qmainlp:
    mov     eax, 1          ; _exit call
    mov     ebx, 0          ; success code
    int     80h
