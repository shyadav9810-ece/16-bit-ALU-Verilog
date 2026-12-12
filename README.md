# 16-bit ALU Design using Verilog HDL

## Project Overview
This project focuses on the RTL design and functional verification of a 16-bit Arithmetic Logic Unit (ALU) using Verilog Hardware Description Language (HDL).

The design is developed and simulated using Xilinx Vivado.

## Project Specifications

- Data Width: 16-bit
- Input A: 16-bit
- Input B: 16-bit
- Selection Input: 3-bit
- Output: 16-bit
- Carry Flag: 1-bit
- Zero Flag: 1-bit

## Supported Operations

| Select | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Bitwise NOT A |
| 110 | Logical Shift Left |
| 111 | Logical Shift Right |

## Tools Used

- Verilog HDL
- Xilinx Vivado
- RTL Design
- Functional Simulation

## Verification

The design is verified using a Verilog testbench. Simulation waveforms are used to analyze the ALU outputs for different input combinations.

## Future Scope

- FPGA Implementation
- Timing Analysis
- RTL Optimization

## Author

**Shivam Yadav**

B.Tech – Electronics and Communication Engineering
