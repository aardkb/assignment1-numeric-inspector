Assignment 1: Numeric Data Inspector

A. Project Overview
Develop a small x86-64 assembly program ("numeric_inspector.asm") that demonstrates how different data types are stored in memory and how arithmetic operations are performed using processor registers. The primary purpose of the assignment is to explore how low-level computer architecture works, including integer representation, memory sections, and register-based execution.

The program declares variables of different sizes (byte, word, doubleword, quadword) and a constant, moves these values between memory and 64-bit registers using "MOV" and "MOVZX", saves copies into ".bss", and calculates addition, subtraction, multiplication, unsigned division, and signed addition. It prints nothing to the console, so all results were checked in the SASM debugger.

B. Environment and Program Structure
Environment: SASM IDE configured for the x86-64 architecture using the NASM assembler. "section .data": Stores initialized variables in the executable file and RAM before program execution begins. "section .bss": Reserves uninitialized memory space at runtime for storing copied values and arithmetic results without increasing the compiled binary size. "section .text": Contains the executable machine instructions of the program. Entry Point: Defined using "global main" (making the symbol visible to the linker) and the "main:" label, where CPU execution begins. CPU registers (RAX, RCX, RDX, R9, R10) act as fast internal processor storage required for performing arithmetic and moving data, whereas RAM provides larger, addressable storage for variables.

C. Data Representation
Declared Variables and Constants
"byte_value" ("db"): 1 byte (8 bits), initial value "0x2A" (42 in decimal). "word_value" ("dw"): 2 bytes (16 bits), initial value "0x1234" (4660 in decimal). "dword_value" ("dd"): 4 bytes (32 bits), initial value "0x12345678" (305419896 in decimal). "qword_value" ("dq"): 8 bytes (64 bits), initial value "0x1122334455667788". "first_number" ("dq"): 8 bytes (64 bits), initial value "125". "second_number" ("dq"): 8 bytes (64 bits), initial value "8". "signed_number" ("dq"): 8 bytes (64 bits), initial value "-37". "MULTIPLIER" ("equ"): 0 bytes (compile-time constant), value "3".

Difference between "db", "dw", "dd", and "dq": "db" (Define Byte) reserves 1 byte, "dw" (Define Word) reserves 2 bytes, "dd" (Define Doubleword) reserves 4 bytes, and "dq" (Define Quadword) reserves 8 bytes of initialized memory. Variable vs. Constant ("equ"): A variable in ".data" has a memory address in RAM, takes up space, and its value can change while the program runs. A constant created with "equ" (like "MULTIPLIER equ 3") does not use any memory; NASM simply replaces its name with the number "3" during assembly.

Number conversions: 42 is 00101010 in binary and 0x2A in hex. 125 is 01111101 in binary and 0x7D in hex. 8 is 00001000 in binary and 0x08 in hex. Negative numbers use two's complement. For -37 in 8 bits: 37 is 00100101, flip the bits to get 11011010, and add 1 to get 11011011 (0xDB).

Little-endian byte ordering: x86-64 stores the least significant byte at the lowest memory address. Therefore, "qword_value" ("0x1122334455667788") is stored in memory from lowest to highest address in reverse byte order: 88 77 66 55 44 33 22 11.

D. Implementation and Results
Data transfer instructions: "MOVZX" loads "byte_value" ("0x2A") into "RAX" and "word_value" ("0x1234") into "R10" with zero extension. "MOV ECX, [dword_value]" loads the 32-bit value and automatically clears the upper 32 bits of "RCX". Register "R10" was used instead of "RBX" because "RBX" should be preserved and restored before the program ends. Standard "MOV" instructions copy 64-bit values and save results back into ".bss". Arithmetic instructions: "ADD", "SUB", and "IMUL" work with registers to compute 125 + 8, -37 + 8, 125 - 8, and 125 * 8. For "DIV R9", the number to divide is placed in "RDX:RAX", so "RDX" was cleared first using "xor edx, edx". After "DIV", the quotient is stored in "RAX" and the remainder is stored in "RDX".


125 + 8: Expected "133", Actual "133"
125 - 8: Expected "117", Actual "117"
125 * 8: Expected "1000", Actual "1000"
125 / 8 quotient (RAX): Expected "15", Actual "15"
125 / 8 remainder (RDX): Expected "5", Actual "5"
-37 + 8: Expected "-29", Actual "-29"

SASM Screenshots
Registers - docs/screenshots/registers.png
Memory 1 - docs/screenshots/memory.png
Memory 2 - docs/screenshots/memory2.png

E. Instructions to Assemble and Run
1. Open SASM IDE.
2. Go to Settings and choose Mode: x64 and Assembler: NASM.
3. Open "src/numeric_inspector.asm" and press Build.
4. Put breakpoints on "mov [copy_byte], al" and "xor rax, rax", then start debugging and check the registers and memory windows.

F. Reflection
For me, assembly is like talking to the computer directly. I give tasks straight to the processor and memory. It is like opening the hood of a car and looking at what is inside. The more I work with low-level programming, the better I understand the processor of my own laptop.
In this assignment I learned that I must always pay attention to data sizes: byte, word, dword and qword. When I move a value between memory and a register, the size must match, for example `al` for a byte, `r10w` for a word, `ecx` for a dword and `rdx` for a qword. Memory keeps the data, registers are the fast place where the CPU works with it, and instructions like `mov`, `movzx` and `add` move the data and change it. In a high-level language the computer hides this from me, but in assembly I do it myself.
At the beginning I did not understand debugging. I did not know how to set a breakpoint (the mark next to the line number) and how to stop the program at the right line. Also, in the memory window I had to add each variable and choose the correct size (b, w, d or q). If I chose the wrong size, the value looked wrong, so I had to be careful to make the actual values match the expected ones.

Data Representation Analysis
1. Decimal (base-10) is used by humans; binary (base-2, "0" and "1") is used by CPU hardware (transistor states); hexadecimal (base-16, "0-9" and "A-F") is a compact way to write binary numbers where 1 hex digit equals 4 bits.
2. Decimal: 42, Binary: 00101010, Hexadecimal: 0x2A.
3. Byte = 8 bits, word = 16 bits, doubleword = 32 bits, quadword = 64 bits.
4. Unsigned integers store only positive values and zero. Signed integers use the top (most significant) bit as a sign bit ("0" for positive, "1" for negative), allowing negative numbers.
5. To get a negative integer in two's complement, take the binary form of the positive number, invert all bits (0 becomes 1, 1 becomes 0), and add 1.
6. Little-endian byte ordering was used by Intel from the beginning and remained for compatibility. The least significant byte goes to the lowest memory address, so "qword_value" ("0x1122334455667788") is stored as: 88 77 66 55 44 33 22 11.
7. Registers are built directly into the CPU and work almost instantly without memory addresses. RAM is external memory accessed through addresses, which makes it larger but much slower.
8. "MOVZX" copies an 8-bit or 16-bit value into the lower bits of a larger register and fills all remaining upper bits with "0", keeping the unsigned value intact.
9. "MOV" copies data between operands of the exact same size. "MOVZX" moves a smaller source into a larger destination register and fills the extra upper bits with zeros.
10. The instruction pointer ("RIP") holds the address of the next instruction the CPU will execute. General-purpose registers ("RAX", "RCX", "RDX", "R9", "R10") store data operands and intermediate calculation results.
