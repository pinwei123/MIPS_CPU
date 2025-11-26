# MIPS_CPU

A simple MIPS-style CPU implemented in Verilog, designed for learning and teaching CPU architecture. This project demonstrates the complete datapath from instruction fetch, decode, execution to output, helping to understand the core operations of a CPU.

## 🧠 Project Overview

This project implements a 32-bit MIPS CPU with full arithmetic and logic operations, shifting, division, and basic pipeline support. The CPU design emphasizes modularity and readability, making it suitable as a teaching example for learning CPU design, Verilog programming, and instruction execution flow.

## ✅ Design Highlights

The core computational unit, the ALU, is built from multiple 1-bit ALU slices and supports operations including AND, OR, ADD, SUB, SLT, and SLL. The ALU integrates a Shifter, Divider, and HiLo registers to simplify the datapath. The Shifter module uses multiple SLL submodules to implement variable-bit left shifts. The Divider module employs sequential restoring division to compute quotient and remainder, which are stored in HiLo registers. The ALU Control converts control signals into ALU operation selections, while the PC and InstrMem manage instruction fetching. Pipeline registers (IF/ID, ID/EX, MEM/WB) connect different stages of the pipeline, allowing instructions to flow through fetch, decode, execute, and memory access stages. Additionally, the MEM and ID modules handle data access and control signal generation, and the BNE/BEQ module determines branch conditions to ensure correct program flow.

## 🖼 Datapath Diagram

![Datapath](https://github.com/pinwei123/MIPS_CPU/blob/main/cpu/picture/datapath.png)


## 🤝 Contributing

Contributions to improve the CPU architecture or add new modules are welcome, along with corresponding tests and documentation.

