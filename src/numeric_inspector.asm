MULTIPLIER equ 3                        ; constant

section .data
    byte_value    db 0x2A               ; 1 byte
    word_value    dw 0x1234             ; 2 bytes
    dword_value   dd 0x12345678         ; 4 bytes
    qword_value   dq 0x1122334455667788 ; 8 bytes
    first_number  dq 125
    second_number dq 8
    signed_number dq -37

section .text
global main
main:
    ;write your code here
    xor rax, rax
    ret