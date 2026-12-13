
module alu_logic (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Control,

    output reg [31:0] Result
);

    always @(*) begin

        Result = 32'b0;

        case (ALU_Control)

            4'b0100: Result = A & B;       // AND
            4'b0101: Result = A | B;       // OR
            4'b0110: Result = A ^ B;       // XOR
            4'b0111: Result = ~A;          // NOT
            4'b1000: Result = ~(A & B);    // NAND
            4'b1001: Result = ~(A | B);    // NOR

            default: Result = 32'b0;

        endcase
    end

endmodule

