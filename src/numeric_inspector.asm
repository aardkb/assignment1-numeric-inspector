default rel
MULTIPLIER equ 3                        ; constant

section .data
    byte_value    db 0x2A               ; 1 byte
    word_value    dw 0x1234             ; 2 bytes
    dword_value   dd 0x12345678         ; 4 bytes
    qword_value   dq 0x1122334455667788 ; 8 bytes
    first_number  dq 125
    second_number dq 8
    signed_number dq -37

section .bss
    copy_byte     resb 1
    copy_word     resw 1
    copy_dword    resd 1
    copy_qword    resq 1
    copy_first    resq 1
    copy_second   resq 1
    res_add       resq 1
    res_sub       resq 1
    res_imul      resq 1
    res_div_quot  resq 1
    res_div_rem   resq 1
    res_signed    resq 1

section .text
global main
main:
    mov rbp, rsp                        ; for debugging

    ; memory -> registers
    movzx rax, byte [byte_value]        ; zero extension
    movzx r10, word [word_value]
    mov ecx, [dword_value]              ; upper half of RCX = 0
    mov rdx, [qword_value]
    mov r8, [first_number]
    mov r9, [second_number]

    ; registers -> memory
    mov [copy_byte], al
    mov [copy_word], r10w
    mov [copy_dword], ecx
    mov [copy_qword], rdx
    mov [copy_first], r8
    mov [copy_second], r9
    
    ; addition: 125 + 8
    mov rax, r8
    add rax, r9
    mov [res_add], rax

    ; subtraction: 125 - 8
    mov rax, r8
    sub rax, r9
    mov [res_sub], rax

    ; multiplication: 125 * 8
    mov rax, r8
    imul rax, r9
    mov [res_imul], rax

    ; unsigned division: 125 / 8
    mov rax, r8
    xor edx, edx                        ; clear RDX before div
    div r9
    mov [res_div_quot], rax
    mov [res_div_rem], rdx

    ; signed addition: -37 + 8
    mov rax, [signed_number]
    add rax, r9
    mov [res_signed], rax

    xor rax, rax
    ret