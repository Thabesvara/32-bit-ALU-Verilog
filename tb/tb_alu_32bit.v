module tb_alu_32bit;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] ALU_Control;

    wire [31:0] Result;
    wire Carry, Zero, Overflow, Negative;

    integer total;
    integer passed;
    integer failed;

    // DUT
    alu_32bit DUT (
        .A(A),
        .B(B),
        .ALU_Control(ALU_Control),
        .Result(Result),
        .Carry(Carry),
        .Zero(Zero),
        .Overflow(Overflow),
        .Negative(Negative)
    );

    // Apply inputs and compare outputs
    task check_alu;

        input [3:0] op;
        input [31:0] a;
        input [31:0] b;
        input [31:0] exp_result;
        input exp_carry;
        input exp_zero;
        input exp_overflow;
        input exp_negative;

        begin
            A = a;
            B = b;
            ALU_Control = op;

            #10;

            total = total + 1;

            if ((Result !== exp_result) ||
                (Carry !== exp_carry) ||
                (Zero !== exp_zero) ||
                (Overflow !== exp_overflow) ||
                (Negative !== exp_negative)) begin

                failed = failed + 1;

                $display("FAIL: OP=%b A=%h B=%h",
                         op, a, b);

                $display("Expected: R=%h C=%b Z=%b V=%b N=%b",
                         exp_result, exp_carry, exp_zero,
                         exp_overflow, exp_negative);

                $display("Actual  : R=%h C=%b Z=%b V=%b N=%b",
                         Result, Carry, Zero, Overflow, Negative);

            end
            else begin
                passed = passed + 1;
                $display("PASS: OP=%b RESULT=%h", op, Result);
            end
        end

    endtask


    initial begin

        total = 0;
        passed = 0;
        failed = 0;

        A = 0;
        B = 0;
        ALU_Control = 0;

        $dumpfile("alu_wave.vcd");
        $dumpvars(0, tb_alu_32bit);

        $display("\n32-bit ALU Simulation Started\n");

        // Addition
        check_alu(4'b0000, 32'd5, 32'd3,
                  32'd8, 0, 0, 0, 0);

        check_alu(4'b0000, 32'hFFFFFFFF, 32'd1,
                  32'h00000000, 1, 1, 0, 0);

        check_alu(4'b0000, 32'h7FFFFFFF, 32'd1,
                  32'h80000000, 0, 0, 1, 1);

        // Subtraction
        check_alu(4'b0001, 32'd5, 32'd3,
                  32'd2, 1, 0, 0, 0);

        check_alu(4'b0001, 32'd3, 32'd5,
                  32'hFFFFFFFE, 0, 0, 0, 1);

        check_alu(4'b0001, 32'h80000000, 32'd1,
                  32'h7FFFFFFF, 1, 0, 1, 0);

        // Increment
        check_alu(4'b0010, 32'd10, 32'd0,
                  32'd11, 0, 0, 0, 0);

        check_alu(4'b0010, 32'hFFFFFFFF, 32'd0,
                  32'h00000000, 1, 1, 0, 0);

        check_alu(4'b0010, 32'h7FFFFFFF, 32'd0,
                  32'h80000000, 0, 0, 1, 1);

        // Decrement
        check_alu(4'b0011, 32'd10, 32'd0,
                  32'd9, 1, 0, 0, 0);

        check_alu(4'b0011, 32'd0, 32'd0,
                  32'hFFFFFFFF, 0, 0, 0, 1);

        check_alu(4'b0011, 32'h80000000, 32'd0,
                  32'h7FFFFFFF, 1, 0, 1, 0);

        // Logical operations
        check_alu(4'b0100, 32'hF0F0F0F0, 32'h0FF00FF0,
                  32'h00F000F0, 0, 0, 0, 0);

        check_alu(4'b0101, 32'hF0000000, 32'h0000000F,
                  32'hF000000F, 0, 0, 0, 1);

        check_alu(4'b0110, 32'hAAAAAAAA, 32'h55555555,
                  32'hFFFFFFFF, 0, 0, 0, 1);

        check_alu(4'b0111, 32'h00000000, 32'd0,
                  32'hFFFFFFFF, 0, 0, 0, 1);

        check_alu(4'b1000, 32'hFFFFFFFF, 32'hFFFFFFFF,
                  32'h00000000, 0, 1, 0, 0);

        check_alu(4'b1001, 32'h00000000, 32'h00000000,
                  32'hFFFFFFFF, 0, 0, 0, 1);

        // Shift operations
        check_alu(4'b1010, 32'h80000001, 32'd1,
                  32'h00000002, 1, 0, 0, 0);

        check_alu(4'b1011, 32'h80000001, 32'd1,
                  32'h40000000, 1, 0, 0, 0);

        check_alu(4'b1100, 32'h80000001, 32'd1,
                  32'hC0000000, 1, 0, 0, 1);

        // Shift by zero
        check_alu(4'b1010, 32'h12345678, 32'd0,
                  32'h12345678, 0, 0, 0, 0);

        check_alu(4'b1011, 32'h12345678, 32'd0,
                  32'h12345678, 0, 0, 0, 0);

        // Maximum shift amount
        check_alu(4'b1010, 32'h00000002, 32'd31,
                  32'h00000000, 1, 1, 0, 0);

        // Invalid operation codes
        check_alu(4'b1101, 32'hFFFFFFFF, 32'hFFFFFFFF,
                  32'h00000000, 0, 0, 0, 0);

        check_alu(4'b1110, 32'hFFFFFFFF, 32'hFFFFFFFF,
                  32'h00000000, 0, 0, 0, 0);

        check_alu(4'b1111, 32'hFFFFFFFF, 32'hFFFFFFFF,
                  32'h00000000, 0, 0, 0, 0);


        // Simulation summary
        $display("\n------------------------------");
        $display("       SIMULATION SUMMARY");
        $display("------------------------------");

        $display("Total tests : %0d", total);
        $display("Passed      : %0d", passed);
        $display("Failed      : %0d", failed);

        if (failed == 0)
            $display("Result      : ALL TESTS PASSED");
        else
            $display("Result      : SOME TESTS FAILED");

        $display("------------------------------\n");

        $finish;

    end

endmodule

