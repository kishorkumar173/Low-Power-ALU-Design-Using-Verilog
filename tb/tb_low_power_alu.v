`timescale 1ns/1ps

module tb_low_power_alu;

    reg enable;
    reg [7:0] A;
    reg [7:0] B;
    reg [3:0] opcode;

    wire [7:0] result;
    wire carry;
    wire overflow;
    wire zero;
    wire negative;

    low_power_alu uut (
        .enable(enable),
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin

        $dumpfile("alu.vcd");
        $dumpvars(0, tb_low_power_alu);

        $display("Starting Low-Power ALU Testbench");

        enable = 1;

        A = 8'd20;
        B = 8'd10;

        // ADD
        opcode = 4'b0000;
        #10;

        // SUB
        opcode = 4'b0001;
        #10;

        // AND
        opcode = 4'b0010;
        #10;

        // OR
        opcode = 4'b0011;
        #10;

        // XOR
        opcode = 4'b0100;
        #10;

        // NOT
        opcode = 4'b0101;
        #10;

        // SHIFT LEFT
        opcode = 4'b0110;
        #10;

        // SHIFT RIGHT
        opcode = 4'b0111;
        #10;

        // INCREMENT
        opcode = 4'b1000;
        #10;

        // DECREMENT
        opcode = 4'b1001;
        #10;

        // COMPARE
        opcode = 4'b1010;
        #10;

        // OVERFLOW TEST
        A = 8'd127;
        B = 8'd1;
        opcode = 4'b0000;
        #10;

        // LOW POWER MODE
        enable = 0;
        opcode = 4'b0000;
        #10;

        $display("Simulation Completed");

        $finish;
    end

    initial begin
        $monitor(
            "Time=%0t | Enable=%b | Opcode=%b | A=%d | B=%d | Result=%d | Carry=%b | Overflow=%b | Zero=%b | Negative=%b",
            $time,
            enable,
            opcode,
            A,
            B,
            result,
            carry,
            overflow,
            zero,
            negative
        );
    end

endmodule