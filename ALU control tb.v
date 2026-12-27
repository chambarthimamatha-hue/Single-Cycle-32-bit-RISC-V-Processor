module ALU_Control_tb;

reg [1:0] ALUOp;
reg [2:0] funct3;
reg [6:0] funct7;

wire [3:0] ALU_Control;

ALU_Control uut(
    .ALUOp(ALUOp),
    .funct3(funct3),
    .funct7(funct7),
    .ALU_Control(ALU_Control)
);

initial begin

    $dumpfile("alu_control.vcd");
    $dumpvars(0, ALU_Control_tb);

    $monitor("Time=%0t | ALUOp=%b | funct3=%b | funct7=%b | ALU_Control=%b",
              $time, ALUOp, funct3, funct7, ALU_Control);

    // Load instruction (ADD)
    ALUOp = 2'b00;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // Store instruction (ADD)
    ALUOp = 2'b00;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // Branch instruction (SUB)
    ALUOp = 2'b01;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // R-type ADD
    ALUOp = 2'b10;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // R-type SUB
    ALUOp = 2'b10;
    funct3 = 3'b000;
    funct7 = 7'b0100000;
    #10;

    // R-type AND
    ALUOp = 2'b10;
    funct3 = 3'b111;
    funct7 = 7'b0000000;
    #10;

    // R-type OR
    ALUOp = 2'b10;
    funct3 = 3'b110;
    funct7 = 7'b0000000;
    #10;

    // R-type SLT
    ALUOp = 2'b10;
    funct3 = 3'b010;
    funct7 = 7'b0000000;
    #10;

    // I-type ADDI
    ALUOp = 2'b11;
    funct3 = 3'b000;
    funct7 = 7'b0000000;
    #10;

    // I-type ANDI
    ALUOp = 2'b11;
    funct3 = 3'b111;
    funct7 = 7'b0000000;
    #10;

    // I-type ORI
    ALUOp = 2'b11;
    funct3 = 3'b110;
    funct7 = 7'b0000000;
    #10;

    // I-type SLTI
    ALUOp = 2'b11;
    funct3 = 3'b010;
    funct7 = 7'b0000000;
    #10;

    // Unsupported operation
    ALUOp = 2'b10;
    funct3 = 3'b101;
    funct7 = 7'b0000000;
    #10;

    $finish;

end

endmodule
