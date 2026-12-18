##**ALU**


Planned Inputs:
|clk| |1 bit|, 
reset -- 1 bit, 
A --  32 bit, 
B -- 32 bit,
Op -- 4 bit,
enable -- 1 bit

Planned Outputs: 
Result -- 32 bit
carry -- 1 bit
overflow -- 1 bit
zero -- 1 bit
valid_out -- 1 bit

Planned operations to support -- RISCV

0 -- 4'b0000 ADD, A + B 
1 -- 4'b0001 SLL, Logical left shift a by b[4:0]
2 -- 4'b0010 SLT, if A < B output 1 else 0 (signed)
3 -- 4'b0011 USLT, if A < B output 1 else 0 (unsigned)
4 -- 4'b0100 XOR, bitwise a ^ b
5 -- 4'b0101 SRL, Logical right shift a by b[4:0]
6 -- 4'b0110 OR, bitwise a | b
7 -- 4'b0111 AND, bitwise a & b
8 -- 4'b1000 SUB, A - B
9 -- 4'b1001 CLZ, Count how many 0's appear from MSB to first 1 in A (return 32 if no 0's)
10 -- 4'b1010 POPCNT, Count how many 1's appear in A
11 -- 4'b1011 SADD, Clamps overlow to INT_MAX or INT_MIN 
12 -- 4'b1100 EQ, Output 1 if a == b
13 -- 4'b1101 SRA, Arithmetic right shift a by b[4:0] (Sign but of a[31] is replicated)
14 -- 4'b1110 ROR, Shift a by b[4:0] but don't throw away bits, like pacman ghost going off the edge
15 -- 4'b1111 PASS_B, Output B

