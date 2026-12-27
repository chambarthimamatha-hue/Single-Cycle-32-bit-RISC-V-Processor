module Data_Memory_tb;

reg clk;
reg MemRead;
reg MemWrite;
reg [31:0] address;
reg [31:0] write_data;

wire [31:0] read_data;

Data_Memory uut(
    .clk(clk),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .address(address),
    .write_data(write_data),
    .read_data(read_data)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    $dumpfile("data_memory.vcd");
  $dumpvars(1, Data_Memory_tb);

    $monitor("Time=%0t | MemRead=%b | MemWrite=%b | Address=%h | Write_Data=%h | Read_Data=%h",
             $time, MemRead, MemWrite, address, write_data, read_data);

    // Initial values
    MemRead = 0;
    MemWrite = 0;
    address = 32'd0;
    write_data = 32'd0;

    #10;

    // Write data into memory location 0
    MemWrite = 1;
    address = 32'd0;
    write_data = 32'd100;
    #10;

    // Stop writing
    MemWrite = 0;

    // Read data from memory location 0
    MemRead = 1;
    address = 32'd0;
    #10;

    // Write data into memory location 1
    MemRead = 0;
    MemWrite = 1;
    address = 32'd4;
    write_data = 32'd200;
    #10;

    // Read data from memory location 1
    MemWrite = 0;
    MemRead = 1;
    address = 32'd4;
    #10;

    // Read data from memory location 0 again
    address = 32'd0;
    #10;

    // Disable memory read
    MemRead = 0;
    #10;

    // Finish simulation
    $finish;

end

endmodule
