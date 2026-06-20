module low_power_alu #(
    parameter WIDTH = 8
)(
    input  wire enable,
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire [3:0] opcode,

    output reg [WIDTH-1:0] result,
    output reg carry,
    output reg overflow,
    output wire zero,
    output wire negative
);

    // Operand Isolation (Low-Power Concept)
    wire [WIDTH-1:0] A_iso;
    wire [WIDTH-1:0] B_iso;

    assign A_iso = enable ? A : {WIDTH{1'b0}};
    assign B_iso = enable ? B : {WIDTH{1'b0}};

    always @(*) begin

        result   = 0;
        carry    = 0;
        overflow = 0;

        case(opcode)

           // ADD
4'b0000: begin
    {carry, result} = A_iso + B_iso;

    overflow = (~(A_iso[WIDTH-1] ^ B_iso[WIDTH-1])) &
               (A_iso[WIDTH-1] ^ result[WIDTH-1]);
end

// SUB
4'b0001: begin
    {carry, result} = A_iso - B_iso;

    overflow = ((A_iso[WIDTH-1] ^ B_iso[WIDTH-1])) &
               (A_iso[WIDTH-1] ^ result[WIDTH-1]);
end

            // AND
            4'b0010:
                result = A_iso & B_iso;

            // OR
            4'b0011:
                result = A_iso | B_iso;

            // XOR
            4'b0100:
                result = A_iso ^ B_iso;

            // NOT A
            4'b0101:
                result = ~A_iso;

            // SHIFT LEFT
            4'b0110:
                result = A_iso << 1;

            // SHIFT RIGHT
            4'b0111:
                result = A_iso >> 1;

            // INCREMENT
            4'b1000:
                result = A_iso + 1;

            // DECREMENT
            4'b1001:
                result = A_iso - 1;

            // COMPARE
            4'b1010:
                result = (A_iso == B_iso) ? 8'b00000001 : 8'b00000000;

            default:
                result = 0;

        endcase
    end

    assign zero     = (result == 0);
    assign negative = result[WIDTH-1];

endmodule