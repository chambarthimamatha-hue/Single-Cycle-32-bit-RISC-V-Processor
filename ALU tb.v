module ALU_tb;

reg [31:0] A;
reg [31:0] B;
reg [3:0] ALU_Control;

wire [31:0] Result;
wire Zero;

ALU uut(
    .A(A),
    .B(B),
    .ALU_Control(ALU_Control),
    .Result(Result),
    .Zero(Zero)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, ALU_tb);

    $monitor("Time=%0t | A=%d | B=%d | ALU_Control=%b | Result=%d | Zero=%b",
              $time, A, B, ALU_Control, Result, Zero);

    // ADD
    A = 32'd10;
    B = 32'd5;
    ALU_Control = 4'b0000;
    #10;

    // SUB
    A = 32'd10;
    B = 32'd5;
    ALU_Control = 4'b0001;
    #10;

    // AND
    A = 32'h0000000A;
    B = 32'h0000000C;
    ALU_Control = 4'b0010;
    #10;

    // OR
    A = 32'h0000000A;
    B = 32'h0000000C;
    ALU_Control = 4'b0011;
    #10;

    // SLT (A < B)
    A = 32'd5;
    B = 32'd10;
    ALU_Control = 4'b0100;
    #10;

    // SLT (A > B)
    A = 32'd15;
    B = 32'd10;
    ALU_Control = 4'b0100;
    #10;

    // Zero output test (SUB)
    A = 32'd10;
    B = 32'd10;
    ALU_Control = 4'b0001;
    #10;

    // Negative number test (SLT)
    A = -32'sd5;
    B = 32'd3;
    ALU_Control = 4'b0100;
    #10;

    $finish;

end

endmodule
