module Instruction_Memory_tb;

reg [31:0] address;
wire [31:0] instruction;

// Instantiate Instruction Memory
Instruction_Memory uut(
    .address(address),
    .instruction(instruction)
);

initial begin

    $dumpfile("instruction_memory.vcd");
    $dumpvars(0, Instruction_Memory_tb);

    $monitor("Time=%0t | Address=%0d | Instruction=%h",
              $time, address, instruction);

    // Test Instruction 0
    address = 32'd0;
    #10;

    // Test Instruction 1
    address = 32'd4;
    #10;

    // Test Instruction 2
    address = 32'd8;
    #10;

    // Test Instruction 3
    address = 32'd12;
    #10;

    // Test Instruction 4
    address = 32'd16;
    #10;

    // Test Instruction 5
    address = 32'd20;
    #10;

    // Test Instruction 6
    address = 32'd24;
    #10;

    // Test Instruction 7
    address = 32'd28;
    #10;

    $finish;

end

endmodule
