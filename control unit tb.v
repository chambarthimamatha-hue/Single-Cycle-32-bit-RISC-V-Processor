module Control_Unit_tb;

reg [6:0] opcode;

wire RegWrite;
wire ALUSrc;
wire MemRead;
wire MemWrite;
wire MemtoReg;
wire Branch;
wire [1:0] ALUOp;

// Instantiate Control Unit
Control_Unit uut(
    .opcode(opcode),
    .RegWrite(RegWrite),
    .ALUSrc(ALUSrc),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemtoReg(MemtoReg),
    .Branch(Branch),
    .ALUOp(ALUOp)
);

initial begin

    $dumpfile("control_unit.vcd");
  $dumpvars(1, Control_Unit_tb);

    $monitor("Time=%0t | Opcode=%b | RegWrite=%b | ALUSrc=%b | MemRead=%b | MemWrite=%b | MemtoReg=%b | Branch=%b | ALUOp=%b",
    $time, opcode, RegWrite, ALUSrc, MemRead, MemWrite, MemtoReg, Branch, ALUOp);

    // R-Type Instruction (ADD)
    opcode = 7'b0110011;
    #10;

    // I-Type Instruction (ADDI)
    opcode = 7'b0010011;
    #10;

    // Load Word (LW)
    opcode = 7'b0000011;
    #10;

    // Store Word (SW)
    opcode = 7'b0100011;
    #10;

    // Branch Equal (BEQ)
    opcode = 7'b1100011;
    #10;

    // Invalid Opcode
    opcode = 7'b1111111;
    #10;

    $finish;

end

endmodule
