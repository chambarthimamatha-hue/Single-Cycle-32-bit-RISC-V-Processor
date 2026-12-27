
`timescale 1ns/1ps

module RISCV_Testbench;

// Clock and Reset
reg clk;
reg reset;

// Processor Outputs
wire [31:0] pc_out;
wire [31:0] instruction_out;
wire [31:0] alu_result_out;
wire [31:0] memory_data_out;

integer errors;

// DUT Instantiation
Single_Cycle_RISCV DUT(
    .clk(clk),
    .reset(reset),
    .pc_out(pc_out),
    .instruction_out(instruction_out),
    .alu_result_out(alu_result_out),
    .memory_data_out(memory_data_out)
);

// Clock Generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Verification Task
task check_value;
    input [8*40-1:0] label;
    input [31:0] actual;
    input [31:0] expected;

    begin
        if(actual !== expected) begin
            $display("FAIL: %0s | Actual=%h Expected=%h",
                     label, actual, expected);
            errors = errors + 1;
        end
        else begin
            $display("PASS: %0s | Value=%h",
                     label, actual);
        end
    end
endtask

// Main Test Sequence
initial begin

    // Waveform Generation
    $dumpfile("RISCV_waveform.vcd");
  $dumpvars(1, RISCV_Testbench);

    errors = 0;
    reset = 1;

    #12;
    reset = 0;

    $display("\n===== RISCV PROCESSOR TEST STARTED =====");

    // Instruction 1: ADDI x1, x0, 5
    @(posedge clk);
    #1;

    check_value("PC after ADDI x1", pc_out, 32'h00000004);
    check_value("Register x1", DUT.RF.registers[1], 32'd5);


    // Instruction 2: ADDI x2, x0, 7
    @(posedge clk);
    #1;

    check_value("PC after ADDI x2", pc_out, 32'h00000008);
    check_value("Register x2", DUT.RF.registers[2], 32'd7);


    // Instruction 3: ADD x3, x1, x2
    @(posedge clk);
    #1;

    check_value("PC after ADD", pc_out, 32'h0000000C);
    check_value("Addition Result x3", DUT.RF.registers[3], 32'd12);


    // Instruction 4: SW x3, 0(x0)
    @(posedge clk);
    #1;

    check_value("PC after STORE", pc_out, 32'h00000010);
    check_value("Memory Write", DUT.DM.memory[0], 32'd12);


    // Instruction 5: LW x4, 0(x0)
    @(posedge clk);
    #1;

    check_value("PC after LOAD", pc_out, 32'h00000014);
    check_value("Loaded Data x4", DUT.RF.registers[4], 32'd12);


    // Instruction 6: BEQ x3, x4, 8
    @(posedge clk);
    #1;

    check_value("Branch Target PC", pc_out, 32'h0000001C);
    check_value("Skipped Register x5", DUT.RF.registers[5], 32'd0);


    // Instruction 7: ADDI x6, x0, 1
    @(posedge clk);
    #1;

    check_value("Final PC", pc_out, 32'h00000020);
    check_value("Register x6", DUT.RF.registers[6], 32'd1);


    // Final Verification
    $display("\n===== FINAL PROCESSOR RESULTS =====");

    $display("x1 = %d", DUT.RF.registers[1]);
    $display("x2 = %d", DUT.RF.registers[2]);
    $display("x3 = %d", DUT.RF.registers[3]);
    $display("x4 = %d", DUT.RF.registers[4]);
    $display("x5 = %d", DUT.RF.registers[5]);
    $display("x6 = %d", DUT.RF.registers[6]);

    $display("Memory[0] = %d", DUT.DM.memory[0]);

    $display("\n===== VERIFICATION SUMMARY =====");

    if(errors == 0)
        $display("***** ALL TESTS PASSED *****");
    else
        $display("***** TEST FAILED: %0d ERRORS *****", errors);

    $finish;

end

endmodule
