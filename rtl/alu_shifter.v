
module alu_shifter (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Control,

    output reg [31:0] Result,
    output reg Carry
);

    wire [4:0] shift_amount;

    assign shift_amount = B[4:0];

    always @(*) begin

        Result = 32'b0;
        Carry  = 1'b0;

        case (ALU_Control)

            // Left shift
            4'b1010: begin
                Result = A << shift_amount;

                if (shift_amount != 0)
                    Carry = A[32 - shift_amount];
            end

            // Right shift
            4'b1011: begin
                Result = A >> shift_amount;

                if (shift_amount != 0)
                    Carry = A[shift_amount - 1'b1];
            end

            // Arithmetic right shift
            4'b1100: begin
                Result = $signed(A) >>> shift_amount;

                if (shift_amount != 0)
                    Carry = A[shift_amount - 1'b1];
            end

            default: begin
                Result = 32'b0;
                Carry  = 1'b0;
            end

        endcase
    end

endmodule

