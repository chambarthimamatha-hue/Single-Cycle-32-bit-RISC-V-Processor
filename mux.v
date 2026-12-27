
module MUX2 #(parameter WIDTH = 32)(
    input [WIDTH-1:0] input0,
    input [WIDTH-1:0] input1,
    input select,

    output [WIDTH-1:0] output_data
);

assign output_data = select ? input1 : input0;

endmodule
