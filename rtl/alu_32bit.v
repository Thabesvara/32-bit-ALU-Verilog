
module alu_32bit (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  ALU_Control,

    output reg [31:0] Result,
    output reg Carry,
    output reg Zero,
    output reg Overflow,
    output reg Negative
);

    wire [31:0] arith_result;
    wire arith_carry;
    wire arith_overflow;

    wire [31:0] logic_result;

    wire [31:0] shift_result;
    wire shift_carry;

    reg valid_operation;

    // Arithmetic unit
    alu_arithmetic U1 (
        .A(A),
        .B(B),
        .ALU_Control(ALU_Control),
        .Result(arith_result),
        .Carry(arith_carry),
        .Overflow(arith_overflow)
    );

    // Logic unit
    alu_logic U2 (
        .A(A),
        .B(B),
        .ALU_Control(ALU_Control),
        .Result(logic_result)
    );

    // Shifter unit
    alu_shifter U3 (
        .A(A),
        .B(B),
        .ALU_Control(ALU_Control),
        .Result(shift_result),
        .Carry(shift_carry)
    );

    // Select the operation
    always @(*) begin

        Result = 32'b0;
        Carry = 1'b0;
        Zero = 1'b0;
        Overflow = 1'b0;
        Negative = 1'b0;
        valid_operation = 1'b0;

        case (ALU_Control)

            // Arithmetic operations
            4'b0000,
            4'b0001,
            4'b0010,
            4'b0011: begin

                Result = arith_result;
                Carry = arith_carry;
                Overflow = arith_overflow;
                valid_operation = 1'b1;

            end

            // Logical operations
            4'b0100,
            4'b0101,
            4'b0110,
            4'b0111,
            4'b1000,
            4'b1001: begin

                Result = logic_result;
                valid_operation = 1'b1;

            end

            // Shift operations
            4'b1010,
            4'b1011,
            4'b1100: begin

                Result = shift_result;
                Carry = shift_carry;
                valid_operation = 1'b1;

            end

            default: begin

                Result = 32'b0;
                Carry = 1'b0;
                Overflow = 1'b0;
                valid_operation = 1'b0;

            end

        endcase

        if (valid_operation) begin
            Zero = (Result == 32'b0);
            Negative = Result[31];
        end

    end

endmodule

