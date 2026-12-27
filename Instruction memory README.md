# RISC-V Instruction Memory (32-bit)

## 📌 Overview
Designed and implemented a 32-bit Instruction Memory module using Verilog HDL as part of a 32-bit RISC-V Single-Cycle Processor.

Instruction Memory stores machine-code instructions and provides the corresponding instruction based on the Program Counter (PC) address.

## ⚙️ Specifications
- **Data Width:** 32 bits
- **Memory Depth:** 64 instructions
- **HDL:** Verilog
- **Architecture:** RISC-V RV32I

## 🔍 Working Principle
1. Receives the instruction address from the Program Counter.
2. Accesses the corresponding memory location.
3. Outputs the selected 32-bit instruction.

## 🛠️ Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- GTKWave

## 📂 Project Files
- `Instruction_Memory.v` – Design module.
- `Instruction_Memory_tb.v` – Testbench for verification.

## 🚀 Project Objective
To understand instruction fetching and memory access in a RISC-V processor architecture.
