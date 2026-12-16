# Assignment 1: Numeric Data Inspector

## A. Project Overview
This project is an x86-64 NASM program written in SASM. It declares variables of different sizes, loads them into registers with MOV and MOVZX, stores copies in memory, and performs addition, subtraction, multiplication, unsigned division and one signed addition. All results are stored in memory and checked with the SASM debugger.

## B. Environment and Program Structure
- **IDE:** SASM · **Assembler:** NASM · **Mode:** x64 · **Syntax:** Intel (NASM)
- `section .data` holds variables with initial values.
- `section .bss` reserves empty memory for copies and results (`resq 1` = 8 bytes).
- `section .text` holds the instructions. `global main` and `main:` mark the entry point.
- `MULTIPLIER equ 3` is a constant: it is not stored in memory, NASM replaces it with 3.

| Variable | Directive | Size |
|---|---|---|
| byte_value | db | 1 byte |
| word_value | dw | 2 bytes |
| dword_value | dd | 4 bytes |
| qword_value | dq | 8 bytes |
| first_number, second_number, signed_number | dq | 8 bytes each |

## C. Data Representation Analysis
1. Binary uses 2 digits (0 and 1), decimal uses 10 digits (0–9), and hexadecimal uses 16 symbols (0–9 and A–F).
2. 42 in binary is 101010, and in hexadecimal it is 0x2A.
3. A byte has 8 bits, a word has 16 bits, a doubleword has 32 bits, and a quadword has 64 bits.
4. A signed integer can be positive or negative. An unsigned integer has no sign: it starts from 0 and can only be zero or positive, never negative.
5. A negative number is shown in hexadecimal using two's complement. For example, −29 in one byte is E3.
6. In memory the bytes are stored in reverse order: the smallest byte comes first. This is called little-endian.
7. A register is much faster because it is inside the processor, so the CPU does not need to go to memory to get the value. Memory is outside the processor and slower.
8. After MOVZX, RAX holds the same value as the byte (0x2A), and all the empty upper bits are filled with zeros: RAX = 0x000000000000002A.
9. MOV copies a value when both sides have the same size. MOVZX copies a small value into a bigger register and fills the empty upper part with zeros.
10. The instruction pointer (RIP) shows which line the processor will read and run next. In the SASM debugger, this is the yellow line. General-purpose registers like RAX and RBX hold the data that the instructions work with.

## D. Implementation and Results

| Operation | Instruction | Expected | Actual |
|---|---|---|---|
| 125 + 8 | ADD | 133 | 133 |
| 125 − 8 | SUB | 117 | 117 |
| 125 × 8 | IMUL | 1000 | 1000 |
| 125 ÷ 8 | DIV | 15, rem. 5 | 15, rem. 5 |
| −37 + 8 | ADD (signed) | −29 | −29 (0xFFFFFFFFFFFFFFE3) |

**Registers after loading (Part B):**
![Registers](docs/screenshots/registers.png)

**Memory after arithmetic (Part C):**
![Memory](docs/screenshots/memory.png)

## E. Instructions to Assemble and Run
1. Open `src/numeric_inspector.asm` in SASM.
2. Settings → Build: Assembler **NASM**, Mode **x64**.
3. Click **Build**.
4. Set breakpoints and press **F5** to debug. Use **Show registers** and **Show memory** to check values.

## F. Reflection
I learned how numbers are stored inside the computer and how to check a program step by step with the debugger. At first, it was hard to get used to the reversed byte order and the way negative numbers are written. Python is easy and short, but in assembly you control every small detail yourself.
