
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
