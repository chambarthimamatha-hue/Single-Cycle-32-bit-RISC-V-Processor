module Branch_Logic_tb;

reg Branch;
reg Zero;

wire PCSrc;

Branch_Logic uut(
    .Branch(Branch),
    .Zero(Zero),
    .PCSrc(PCSrc)
);

initial begin

    $dumpfile("branch_logic.vcd");
    $dumpvars(0, Branch_Logic_tb);

    $monitor("Time=%0t | Branch=%b | Zero=%b | PCSrc=%b",
              $time, Branch, Zero, PCSrc);

    // Case 1
    Branch = 0;
    Zero = 0;
    #10;

    // Case 2
    Branch = 0;
    Zero = 1;
    #10;

    // Case 3
    Branch = 1;
    Zero = 0;
    #10;

    // Case 4
    Branch = 1;
    Zero = 1;
    #10;

    $finish;

end

endmodule
