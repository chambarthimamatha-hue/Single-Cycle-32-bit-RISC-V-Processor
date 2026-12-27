`timescale 1ns/1ps
module Program_Counter(
    input clk,
    input reset,
    input [31:0] next_pc,
    output reg [31:0] pc
);

always @(posedge clk or posedge reset)
begin
    if (reset)
        pc <= 32'b0;
    else
        pc <= next_pc;
end

endmodule

module Instruction_Memory(
    input [31:0] address,
    output [31:0] instruction
);
reg [31:0] memory [0:63];
initial begin
    // ADDI x1, x0, 5
    memory[0] = 32'h00500093;

    // ADDI x2, x0, 7
    memory[1] = 32'h00700113;

    // ADD x3, x1, x2
    memory[2] = 32'h002081B3;

    // SW x3, 0(x0)
    memory[3] = 32'h00302023;

    // LW x4, 0(x0)
    memory[4] = 32'h00002203;

    // BEQ x3, x4, 8
    memory[5] = 32'h00418463;

    // ADDI x5, x0, 99 (should be skipped)
    memory[6] = 32'h06300293;

    // ADDI x6, x0, 1
    memory[7] = 32'h00100313;
end
assign instruction = memory[address[7:2]];
endmodule

module Control_Unit(
    input [6:0] opcode,
    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg MemtoReg,
    output reg Branch,
    output reg [1:0] ALUOp
);

always @(*) begin

    RegWrite = 0;
    ALUSrc   = 0;
    MemRead  = 0;
    MemWrite = 0;
    MemtoReg = 0;
    Branch   = 0;
    ALUOp    = 2'b00;
    case(opcode)
        // R-type
        7'b0110011: begin
            RegWrite = 1;
            ALUOp = 2'b10;
        end
        // I-type ADDI
        7'b0010011: begin
            RegWrite = 1;
            ALUSrc = 1;
            ALUOp = 2'b11;
        end
        // Load word
        7'b0000011: begin
            RegWrite = 1;
            ALUSrc = 1;
            MemRead = 1;
            MemtoReg = 1;
            ALUOp = 2'b00;
        end
        // Store word
        7'b0100011: begin
            ALUSrc = 1;
            MemWrite = 1;
            ALUOp = 2'b00;
        end
        // Branch equal
        7'b1100011: begin
            Branch = 1;
            ALUOp = 2'b01;
        end

    endcase
end

endmodule
module Register_File(
    input clk,
    input RegWrite,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] write_data,

    output [31:0] read_data1,
    output [31:0] read_data2
);

reg [31:0] registers [0:31];

integer i;

initial begin
    for(i = 0; i < 32; i = i + 1)
        registers[i] = 32'b0;
end

assign read_data1 = (rs1 == 0) ? 32'b0 : registers[rs1];
assign read_data2 = (rs2 == 0) ? 32'b0 : registers[rs2];

always @(posedge clk) begin
    if(RegWrite && rd != 0)
        registers[rd] <= write_data;

    registers[0] <= 32'b0;
end

endmodule
module Immediate_Generator(
    input [31:0] instruction,
    output reg [31:0] immediate
);

wire [6:0] opcode;

assign opcode = instruction[6:0];

always @(*) begin

    case(opcode)

        // I-type
        7'b0010011,
        7'b0000011: begin
            immediate = {{20{instruction[31]}},
                         instruction[31:20]};
        end

        // S-type
        7'b0100011: begin
            immediate = {{20{instruction[31]}},
                         instruction[31:25],
                         instruction[11:7]};
        end

        // B-type
        7'b1100011: begin
            immediate = {{19{instruction[31]}},
                         instruction[31],
                         instruction[7],
                         instruction[30:25],
                         instruction[11:8],
                         1'b0};
        end

        default:
            immediate = 32'b0;

    endcase
end

endmodule
module ALU_Control(
    input [1:0] ALUOp,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg [3:0] ALU_Control
);

always @(*) begin

    case(ALUOp)

        // Load and Store: Addition
        2'b00:
            ALU_Control = 4'b0000;

        // Branch: Subtraction
        2'b01:
            ALU_Control = 4'b0001;

        // R-type instructions
        2'b10: begin
            case(funct3)

                3'b000: begin
                    if(funct7 == 7'b0100000)
                        ALU_Control = 4'b0001; // SUB
                    else
                        ALU_Control = 4'b0000; // ADD
                end

                3'b111:
                    ALU_Control = 4'b0010; // AND

                3'b110:
                    ALU_Control = 4'b0011; // OR

                3'b010:
                    ALU_Control = 4'b0100; // SLT

                default:
                    ALU_Control = 4'b0000;

            endcase
        end

        // I-type instructions
        2'b11: begin
            case(funct3)

                3'b000:
                    ALU_Control = 4'b0000; // ADDI

                3'b111:
                    ALU_Control = 4'b0010; // ANDI

                3'b110:
                    ALU_Control = 4'b0011; // ORI

                3'b010:
                    ALU_Control = 4'b0100; // SLTI

                default:
                    ALU_Control = 4'b0000;

            endcase
        end

        default:
            ALU_Control = 4'b0000;

    endcase
end

endmodule

module ALU(
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALU_Control,

    output reg [31:0] Result,
    output Zero
);

always @(*) begin

    case(ALU_Control)

        4'b0000:
            Result = A + B; // ADD

        4'b0001:
            Result = A - B; // SUB

        4'b0010:
            Result = A & B; // AND

        4'b0011:
            Result = A | B; // OR

        4'b0100:
            Result = ($signed(A) < $signed(B)) ? 32'd1 : 32'd0;

        default:
            Result = 32'b0;

    endcase
end

assign Zero = (Result == 0);

endmodule

module Data_Memory(
    input clk,
    input MemRead,
    input MemWrite,
    input [31:0] address,
    input [31:0] write_data,

    output [31:0] read_data
);

reg [31:0] memory [0:255];

integer i;

initial begin
    for(i = 0; i < 256; i = i + 1)
        memory[i] = 32'b0;
end

// Asynchronous read
assign read_data = MemRead ? memory[address[9:2]] : 32'b0;

// Synchronous write
always @(posedge clk) begin
    if(MemWrite)
        memory[address[9:2]] <= write_data;
end

endmodule
module Branch_Logic(
    input Branch,
    input Zero,
    output PCSrc
);

assign PCSrc = Branch & Zero;

endmodule

module MUX2 #(parameter WIDTH = 32)(
    input [WIDTH-1:0] input0,
    input [WIDTH-1:0] input1,
    input select,

    output [WIDTH-1:0] output_data
);

assign output_data = select ? input1 : input0;

endmodule

module Single_Cycle_RISCV(
    input clk,
    input reset,

    output [31:0] pc_out,
    output [31:0] instruction_out,
    output [31:0] alu_result_out,
    output [31:0] memory_data_out
);

// Internal wires

wire [31:0] pc;
wire [31:0] next_pc;
wire [31:0] pc_plus4;
wire [31:0] branch_target;

wire [31:0] instruction;

wire RegWrite;
wire ALUSrc;
wire MemRead;
wire MemWrite;
wire MemtoReg;
wire Branch;

wire [1:0] ALUOp;

wire [31:0] read_data1;
wire [31:0] read_data2;

wire [31:0] immediate;
wire [31:0] alu_input2;

wire [3:0] alu_control;
wire [31:0] alu_result;
wire Zero;

wire [31:0] memory_read_data;
wire [31:0] write_back_data;

wire PCSrc;


// 1. Program Counter

Program_Counter PC(
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc)
);


// 2. Instruction Memory

Instruction_Memory IM(
    .address(pc),
    .instruction(instruction)
);


// 3. Control Unit

Control_Unit CU(
    .opcode(instruction[6:0]),
    .RegWrite(RegWrite),
    .ALUSrc(ALUSrc),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemtoReg(MemtoReg),
    .Branch(Branch),
    .ALUOp(ALUOp)
);


// 4. Register File

Register_File RF(
    .clk(clk),
    .RegWrite(RegWrite),
    .rs1(instruction[19:15]),
    .rs2(instruction[24:20]),
    .rd(instruction[11:7]),
    .write_data(write_back_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);


// 5. Immediate Generator

Immediate_Generator IG(
    .instruction(instruction),
    .immediate(immediate)
);


// 6. ALU Control

ALU_Control AC(
    .ALUOp(ALUOp),
    .funct3(instruction[14:12]),
    .funct7(instruction[31:25]),
    .ALU_Control(alu_control)
);


// 7. ALU Input Multiplexer

MUX2 ALU_MUX(
    .input0(read_data2),
    .input1(immediate),
    .select(ALUSrc),
    .output_data(alu_input2)
);


// 8. ALU

ALU ALU_UNIT(
    .A(read_data1),
    .B(alu_input2),
    .ALU_Control(alu_control),
    .Result(alu_result),
    .Zero(Zero)
);


// 9. Data Memory

Data_Memory DM(
    .clk(clk),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .address(alu_result),
    .write_data(read_data2),
    .read_data(memory_read_data)
);


// 10. Write Back Multiplexer

MUX2 WB_MUX(
    .input0(alu_result),
    .input1(memory_read_data),
    .select(MemtoReg),
    .output_data(write_back_data)
);


// 11. Branch Logic

Branch_Logic BL(
    .Branch(Branch),
    .Zero(Zero),
    .PCSrc(PCSrc)
);


// 12. PC + 4

assign pc_plus4 = pc + 32'd4;


// Branch Target Address

assign branch_target = pc + immediate;


// 13. Next PC Multiplexer

MUX2 PC_MUX(
    .input0(pc_plus4),
    .input1(branch_target),
    .select(PCSrc),
    .output_data(next_pc)
);


// Output signals

assign pc_out = pc;
assign instruction_out = instruction;
assign alu_result_out = alu_result;
assign memory_data_out = memory_read_data;

endmodule
