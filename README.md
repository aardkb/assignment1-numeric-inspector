# Assignment 1: Numeric Data Inspector

## A. Project Overview
In this assignment I wrote a small NASM program for x86-64 in SASM.
The program puts numbers of different sizes in memory, copies them to registers and back to memory, and does simple math.
It prints nothing. I checked the results in the SASM debugger.

## B. Environment and Program Structure
SASM, NASM, x64 mode.
.data - variables with start values.
.bss - empty space for copies and results.
.text - the code.
global main and main: show where the program starts.

Registers are fast places inside the CPU. Memory is bigger but slower. The CPU loads a number from memory into a register, works with it, and saves it back.

## C. Data Representation

| Variable | Size | Value |
|---|---|---|
| byte_value (db) | 1 byte | 0x2A |
| word_value (dw) | 2 bytes | 0x1234 |
| dword_value (dd) | 4 bytes | 0x12345678 |
| qword_value (dq) | 8 bytes | 0x1122334455667788 |
| first_number (dq) | 8 bytes | 125 |
| second_number (dq) | 8 bytes | 8 |
| signed_number (dq) | 8 bytes | -37 |
42 = 00101010 = 0x2A
125 = 01111101 = 0x7D
8 = 00001000 = 0x08

A variable uses memory and can change. A constant (MULTIPLIER equ 3) uses no memory, NASM just replaces it with 3.

Negative numbers use two's complement. Example for -37 in 8 bits: 37 is 00100101, flip the bits to get 11011010, add 1 to get 11011011 (0xDB).

qword_value in memory (little-endian), the smallest byte comes first:
88 77 66 55 44 33 22 11

## D. Implementation and Results
"mov" copies a value between a register and memory.
"movzx" copies a small value (1 or 2 bytes) into a big register and fills the rest with zeros. I used it for byte_value (RAX) and word_value (R10).
"mov ecx, [dword_value]" also clears the upper part of RCX.
I used R10 and not RBX, because RBX should be restored before the program ends.
"add", "sub", "imul" work with two registers.
For "div r9" the number to divide is in RDX:RAX, so I cleared RDX first with "xor edx, edx". After "div", the quotient is in RAX and the remainder is in RDX.

| Operation | Expected | Actual |
|---|---|---|
| 125 + 8 | 133 | 133 |
| 125 - 8 | 117 | 117 |
| 125 * 8 | 1000 | 1000 |
| 125 / 8 quotient | 15 | 15 |
| 125 / 8 remainder | 5 | 5 |
| -37 + 8 | -29 | -29 |


![registers](docs/screenshots/registers.png)
![memory 1](docs/screenshots/memory.png)
![memory 2](docs/screenshots/memory2.png)

## E. Instructions to Assemble and Run
1. Open SASM. In Settings choose NASM and x64.
2. Open `src/numeric_inspector.asm".
3. Press Build.
4. Put breakpoints on "mov [copy_byte], al" and "xor rax, rax", then start debugging and look at registers and memory.

## F. Reflection
For me, assembly is like talking to the computer directly. I give tasks straight to the processor and memory. It is like opening the hood of a car and looking at what is inside. The more I work with low-level programming, the better I understand the processor of my own laptop.
In this assignment I learned that I must always pay attention to data sizes: byte, word, dword and qword. When I move a value between memory and a register, the size must match, for example `al` for a byte, `r10w` for a word, `ecx` for a dword and `rdx` for a qword. Memory keeps the data, registers are the fast place where the CPU works with it, and instructions like `mov`, `movzx` and `add` move the data and change it. In a high-level language the computer hides this from me, but in assembly I do it myself.
At the beginning I did not understand debugging. I did not know how to set a breakpoint (the mark next to the line number) and how to stop the program at the right line. Also, in the memory window I had to add each variable and choose the correct size (b, w, d or q). If I chose the wrong size, the value looked wrong, so I had to be careful to make the actual values match the expected ones.

## Answers
1. Binary uses 0 and 1, decimal uses 0-9, hex uses 0-9 and A-F. One hex digit is 4 bits.
2. 42 = 101010 in binary = 0x2A in hex.
3. Byte 8 bits, word 16, doubleword 32, quadword 64.
4. Unsigned numbers are only 0 or bigger. Signed numbers can be negative, the top bit is the sign.
5. Flip all bits and add 1.
6. It is how Intel did it from the beginning and it stayed for compatibility. The low byte goes to the low address: 88 77 66 55 44 33 22 11.
7. A register is inside the CPU and very fast. Memory is outside, bigger and slower, and has addresses.
8. The small value goes into the low bits, all other bits become 0.
9. mov copies between the same sizes. movzx makes a small value bigger with zeros.
10. RIP holds the address of the next instruction. General registers hold data and results.
