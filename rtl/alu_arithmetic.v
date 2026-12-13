
module alu_arithmetic (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Control,

    output reg  [31:0] Result,
    output reg         Carry,
    output reg         Overflow
);

    reg [32:0] temp;

    always @(*) begin

        Result   = 32'b0;
        Carry    = 1'b0;
        Overflow = 1'b0;
        temp     = 33'b0;

        case (ALU_Control)

            4'b0000: begin // ADD
                temp = {1'b0, A} + {1'b0, B};

                Result = temp[31:0];
                Carry  = temp[32];

                Overflow = (~(A[31] ^ B[31])) &
                           (Result[31] ^ A[31]);
            end

            4'b0001: begin // SUB
                temp = {1'b0, A} + {1'b0, ~B} + 33'd1;

                Result = temp[31:0];
                Carry  = temp[32];

                Overflow = (A[31] ^ B[31]) &
                           (Result[31] ^ A[31]);
            end

            4'b0010: begin // INC
                temp = {1'b0, A} + 33'd1;

                Result = temp[31:0];
                Carry  = temp[32];

                Overflow = (~A[31]) & Result[31];
            end

            4'b0011: begin // DEC
                temp = {1'b0, A} + 33'h0FFFFFFFF;

                Result = temp[31:0];
                Carry  = temp[32];

                Overflow = A[31] & (~Result[31]);
            end

            default: begin
                Result   = 32'b0;
                Carry    = 1'b0;
                Overflow = 1'b0;
            end

        endcase
    end

endmodule

