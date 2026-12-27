module Register_File_tb;

reg clk;
reg RegWrite;
reg [4:0] rs1;
reg [4:0] rs2;
reg [4:0] rd;
reg [31:0] write_data;

wire [31:0] read_data1;
wire [31:0] read_data2;

// DUT Instantiation
Register_File uut(
    .clk(clk),
    .RegWrite(RegWrite),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);

// Clock Generation
always #5 clk = ~clk;

initial begin

    $dumpfile("Register_File.vcd");
  $dumpvars(1, Register_File_tb);

    // Initial Values
    clk = 0;
    RegWrite = 0;
    rs1 = 0;
    rs2 = 0;
    rd = 0;
    write_data = 0;

    // Test 1: Write data into register x1
    #10;
    RegWrite = 1;
    rd = 5'd1;
    write_data = 32'd100;

    #10;

    // Test 2: Write data into register x2
    rd = 5'd2;
    write_data = 32'd200;

    #10;

    // Disable writing
    RegWrite = 0;

    // Test 3: Read registers x1 and x2
    rs1 = 5'd1;
    rs2 = 5'd2;

    #10;

    $display("Register x1 = %d", read_data1);
    $display("Register x2 = %d", read_data2);

    // Test 4: Read register x0
    rs1 = 5'd0;
    rs2 = 5'd1;

    #10;

    $display("Register x0 = %d", read_data1);
    $display("Register x1 = %d", read_data2);

    // Test 5: Try writing into register x0
    RegWrite = 1;
    rd = 5'd0;
    write_data = 32'd500;

    #10;

    RegWrite = 0;
    rs1 = 5'd0;

    #10;

    $display("Register x0 after write attempt = %d", read_data1);

    // End Simulation
    #10;
    $finish;

end

endmodule
