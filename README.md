# 32-bit RISC-V Single-Cycle Processor

## 1. Project Overview

Designed and implemented a **32-bit RISC-V Single-Cycle Processor** using Verilog HDL. This project focuses on understanding processor architecture, instruction execution, datapath design, and control signal generation.

The processor integrates multiple hardware modules to perform instruction fetching, decoding, execution, memory access, and register write-back within a single clock cycle.

The design is based on the RISC-V RV32I instruction-set architecture, with support for a selected subset of instructions.

## 2. Processor Specifications

| Parameter          | Description           |
| ------------------ | --------------------- |
| Architecture       | RISC-V                |
| Processor Type     | Single-Cycle          |
| Data Width         | 32 bits               |
| Instruction Width  | 32 bits               |
| Register File      | 32 × 32-bit registers |
| Program Counter    | 32-bit                |
| Instruction Memory | 64 words              |
| Data Memory        | 256 words             |
| HDL                | Verilog               |
| Design Approach    | Modular RTL Design    |

## 3. Architecture Overview

The processor consists of the following major functional units:

- **Program Counter (PC):** Maintains the address of the current instruction.
- **Instruction Memory:** Stores and provides instructions based on the PC address.
- **Control Unit:** Decodes instruction opcodes and generates control signals.
- **Register File:** Provides two read ports and one write port for register operations.
- **Immediate Generator:** Extracts and sign-extends immediate values.
- **ALU Control:** Determines the arithmetic or logical operation.
- **ALU:** Performs arithmetic and logical operations.
- **Data Memory:** Handles load and store operations.
- **Branch Logic:** Determines whether a branch should be taken.
- **Multiplexers:** Select appropriate data inputs throughout the datapath.

## 4. Supported Instructions

The current implementation supports the following RISC-V instruction subset:

| Instruction | Operation | Description     |
| ----------- | --------- | --------------- |
| ADD         | R-Type    | Addition        |
| SUB         | R-Type    | Subtraction     |
| AND         | R-Type    | Bitwise AND     |
| OR          | R-Type    | Bitwise OR      |
| SLT         | R-Type    | Set Less Than   |
| ADDI        | I-Type    | Add Immediate   |
| LW          | I-Type    | Load Word       |
| SW          | S-Type    | Store Word      |
| BEQ         | B-Type    | Branch if Equal |

## 5. Working Principle

The processor executes instructions through the following stages within a single clock cycle:

**1. Instruction Fetch**

- The Program Counter provides the instruction address.
- Instruction Memory fetches the corresponding 32-bit instruction.

**2. Instruction Decode**

- The Control Unit decodes the opcode.
- The Register File reads the required source registers.
- The Immediate Generator extracts immediate values.

**3. Execution**

- ALU Control generates the required ALU operation.
- The ALU performs arithmetic, logical, or comparison operations.

**4. Memory Access**

- Load instructions read data from Data Memory.
- Store instructions write data into Data Memory.

**5. Write Back**

- The Multiplexer selects either ALU output or memory data.
- The selected result is written into the destination register.

**6. Branch Decision**

- Branch Logic evaluates the branch condition.
- The next PC address is selected based on the branch decision.

## 6. Project Structure

```text
RISC-V-Single-Cycle-Processor/
│
├── Program_Counter.v
├── Instruction_Memory.v
├── Control_Unit.v
├── Register_File.v
├── Immediate_Generator.v
├── ALU_Control.v
├── ALU.v
├── Data_Memory.v
├── Branch_Logic.v
├── MUX2.v
│
├── RISC_V_Top.v
├── RISC_V_Top_tb.v
│
└── README.md
```

## 7. Tools and Technologies

- **Verilog HDL:** RTL design and hardware description.
- **EDA Playground:** HDL simulation and functional verification.
- **Icarus Verilog:** Verilog compilation and simulation.
- **GTKWave:** Waveform analysis and signal verification.

## 8. Verification and Simulation

The processor was simulated using a Verilog testbench to verify the integrated datapath and instruction execution.

The verification process includes:

- Instruction fetching and decoding.
- Register read and write operations.
- Arithmetic and logical operations.
- Load and store memory operations.
- Branch condition evaluation.
- Program Counter updates.

Waveforms were analyzed using GTKWave to observe internal signals and verify processor functionality.

## 9. Key Learning Outcomes

- Understanding RISC-V processor architecture.
- Designing modular RTL components using Verilog.
- Understanding instruction encoding and decoding.
- Implementing datapath and control logic.
- Integrating individual modules into a complete processor.
- Functional verification using simulation and waveform analysis.

## 10. Future Enhancements

- Support for additional RV32I instructions.
- Implementation of JAL and JALR instructions.
- Support for different branch conditions.
- Pipeline architecture implementation.
- FPGA-based hardware implementation.
- Synthesis and timing analysis.

## 11. Conclusion

Successfully designed and integrated a 32-bit RISC-V Single-Cycle Processor using Verilog HDL. This project provided practical experience in processor architecture, RTL design, control logic implementation, and functional verification.

**Project Domain:** VLSI | Digital Design | Computer Architecture | RTL Design

**Author:** B.Tech – VLSI Specialization
