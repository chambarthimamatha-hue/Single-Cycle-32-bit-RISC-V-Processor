module ALU_Control(
    input [1:0] ALUOp,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg [3:0] ALU_Control
);

always @(*) begin

    case(ALUOp)

        // Load and Store: Addition
        2'b00:
            ALU_Control = 4'b0000;

        // Branch: Subtraction
        2'b01:
            ALU_Control = 4'b0001;

        // R-type instructions
        2'b10: begin
            case(funct3)

                3'b000: begin
                    if(funct7 == 7'b0100000)
                        ALU_Control = 4'b0001; // SUB
                    else
                        ALU_Control = 4'b0000; // ADD
                end

                3'b111:
                    ALU_Control = 4'b0010; // AND

                3'b110:
                    ALU_Control = 4'b0011; // OR

                3'b010:
                    ALU_Control = 4'b0100; // SLT

                default:
                    ALU_Control = 4'b0000;

            endcase
        end

        // I-type instructions
        2'b11: begin
            case(funct3)

                3'b000:
                    ALU_Control = 4'b0000; // ADDI

                3'b111:
                    ALU_Control = 4'b0010; // ANDI

                3'b110:
                    ALU_Control = 4'b0011; // ORI

                3'b010:
                    ALU_Control = 4'b0100; // SLTI

                default:
                    ALU_Control = 4'b0000;

            endcase
        end

        default:
            ALU_Control = 4'b0000;

    endcase
end

endmodule
