# Low-Power ALU Design Using Verilog

## Overview

This project implements an 8-bit Parameterized Low-Power Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU supports multiple arithmetic and logical operations while incorporating operand isolation and enable-based low-power control to reduce unnecessary switching activity.

The design was verified using Icarus Verilog and GTKWave and demonstrates important VLSI concepts including RTL design, verification, status flag generation, and power-aware digital design.

---

## Features

* Parameterized ALU Architecture
* Arithmetic Operations

  * Addition
  * Subtraction
  * Increment
  * Decrement
* Logical Operations

  * AND
  * OR
  * XOR
  * NOT
* Shift Operations

  * Shift Left
  * Shift Right
* Compare Operation
* Zero Flag Generation
* Carry Flag Generation
* Overflow Flag Generation
* Negative Flag Generation
* Operand Isolation
* Enable-Based Low Power Mode

---

## Project Architecture

Inputs:

* Operand A
* Operand B
* Opcode
* Enable Signal

Outputs:

* Result
* Zero Flag
* Carry Flag
* Overflow Flag
* Negative Flag

Low-Power Feature:

When Enable = 0, inputs are isolated and the ALU output is forced to zero, reducing switching activity.

---

## Supported Operations

| Opcode | Operation   |
| ------ | ----------- |
| 0000   | ADD         |
| 0001   | SUB         |
| 0010   | AND         |
| 0011   | OR          |
| 0100   | XOR         |
| 0101   | NOT A       |
| 0110   | SHIFT LEFT  |
| 0111   | SHIFT RIGHT |
| 1000   | INCREMENT   |
| 1001   | DECREMENT   |
| 1010   | COMPARE     |

---

## Low-Power Design Concept

The project demonstrates operand isolation.

```verilog
assign A_iso = enable ? A : 0;
assign B_iso = enable ? B : 0;
```

When the enable signal is low, unnecessary switching activity is reduced.

---

## Verification

Simulation Tool:

* Icarus Verilog

Waveform Viewer:

* GTKWave

Verification Includes:

* Functional Verification
* Flag Verification
* Overflow Verification
* Low-Power Mode Verification

---

## Sample Results

ADD:

20 + 10 = 30

SUB:

20 - 10 = 10

Overflow Test:

127 + 1 = 128

Overflow Flag = 1

Low-Power Mode:

Enable = 0

Result = 0

---

## Folder Structure

```text
Low-Power-ALU-Verilog/

├── rtl/
├── tb/
├── constraints/
├── images/
├── reports/
├── docs/
├── README.md
└── .gitignore
```

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

---

## Learning Outcomes

* RTL Design
* Combinational Logic Design
* ALU Architecture
* Low-Power Design Concepts
* Functional Verification
* Waveform Analysis
* Git Version Control

---

## Future Improvements

* 16-bit and 32-bit ALU
* Clock Gating
* Pipelined ALU
* FPGA Implementation
* Power Analysis using Vivado
* ASIC Synthesis Flow

---

## Author

Kishor Kumar L


