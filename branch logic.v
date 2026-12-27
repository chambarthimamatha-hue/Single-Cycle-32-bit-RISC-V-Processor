module Branch_Logic(
    input Branch,
    input Zero,
    output PCSrc
);

assign PCSrc = Branch & Zero;

endmodule
