module MUX2_tb;

reg [31:0] input0;
reg [31:0] input1;
reg select;

wire [31:0] output_data;

MUX2 uut(
    .input0(input0),
    .input1(input1),
    .select(select),
    .output_data(output_data)
);

initial begin

    $dumpfile("mux2.vcd");
    $dumpvars(0, MUX2_tb);

    $monitor("Time=%0t | Select=%b | Input0=%h | Input1=%h | Output=%h",
              $time, select, input0, input1, output_data);

    // Test 1: Select input0
    input0 = 32'd10;
    input1 = 32'd20;
    select = 0;
    #10;

    // Test 2: Select input1
    input0 = 32'd10;
    input1 = 32'd20;
    select = 1;
    #10;

    // Test 3: Different input values
    input0 = 32'h000000AA;
    input1 = 32'h000000BB;
    select = 0;
    #10;

    // Test 4: Select input1
    select = 1;
    #10;

    // Test 5: Both inputs are zero
    input0 = 32'd0;
    input1 = 32'd0;
    select = 0;
    #10;

    $finish;

end

endmodule
