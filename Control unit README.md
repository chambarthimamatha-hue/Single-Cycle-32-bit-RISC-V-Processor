# RISC-V Control Unit

## 📌 Overview
Designed a Control Unit using Verilog HDL to decode instruction opcodes and generate control signals required for processor execution.

## ⚙️ Specifications
- **Input:** 7-bit Opcode
- **Outputs:** RegWrite, ALUSrc, MemRead, MemWrite, MemtoReg, Branch, ALUOp
- **HDL:** Verilog

## 🔍 Working Principle
1. Receives the opcode from the instruction.
2. Decodes the instruction type.
3. Generates appropriate control signals for the datapath.

## 🛠️ Tools Used
- Verilog HDL
- EDA Playground
- GTKWave
