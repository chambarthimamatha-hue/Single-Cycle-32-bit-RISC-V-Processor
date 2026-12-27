module Immediate_Generator_tb;

reg [31:0] instruction;
wire [31:0] immediate;
Immediate_Generator uut(
    .instruction(instruction),
    .immediate(immediate)
);

initial begin
    $dumpfile("immediate.vcd");
    $dumpvars(0, Immediate_Generator_tb);
    $monitor("Time=%0t | Instruction=%h | Immediate=%h",
              $time, instruction, immediate);
    // I-type: ADDI x1, x0, 5
    instruction = 32'h00500093;
    #10;

    // I-type: ADDI x2, x0, 10
    instruction = 32'h00A00113;
    #10;

    // I-type: LW x4, 0(x0)
    instruction = 32'h00002203;
    #10;

    // S-type: SW x3, 0(x0)
    instruction = 32'h00302023;
    #10;

    // B-type: BEQ x1, x2, 8
    instruction = 32'h00208463;
    #10;

    // B-type: BEQ x0, x0, 4
    instruction = 32'h00000263;
    #10;

    // Unsupported instruction
    instruction = 32'hFFFFFFFF;
    #10;

    $finish;

end

endmodule
