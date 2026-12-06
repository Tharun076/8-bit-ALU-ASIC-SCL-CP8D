module alu8 (
    input  wire [7:0] A,
    input  wire [7:0] B,
    input  wire [2:0] opcode,
    output reg  [7:0] result,
    output reg        carry,
    output wire       zero
);

always @(*) begin
    result = 8'b0;
    carry  = 1'b0;

    case (opcode)
        3'b000: {carry, result} = {1'b0, A} + {1'b0, B};
        3'b001: begin
            result = A - B;
            carry  = (A < B);
        end
        3'b010: result = A & B;
        3'b011: result = A | B;
        3'b100: result = A ^ B;
        3'b101: result = ~A;
        3'b110: result = A << 1;
        3'b111: result = A >> 1;
        default: result = 8'b0;
    endcase
end

assign zero = (result == 8'b0);

endmodule

