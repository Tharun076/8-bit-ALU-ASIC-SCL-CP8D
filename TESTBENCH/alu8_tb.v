`timescale 1ns/1ps

module alu8_tb;

reg [7:0] A, B;
reg [2:0] opcode;
wire [7:0] result;
wire carry, zero;

alu8 uut (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry),
    .zero(zero)
);

task check;
    input [2:0] op;
    input [7:0] expected_result;
    input expected_carry;
    input expected_zero;
    begin
        opcode = op;
        #10;

        if (result !== expected_result ||
            carry !== expected_carry ||
            zero !== expected_zero)
            $display("FAIL: opcode=%b result=%h carry=%b zero=%b",
                     opcode, result, carry, zero);
        else
            $display("PASS: opcode=%b result=%h carry=%b zero=%b",
                     opcode, result, carry, zero);
    end
endtask

initial begin
    $dumpfile("alu8_tb.vcd");
    $dumpvars(0, alu8_tb);
    A = 8'd20;
    B = 8'd10;

    check(3'b000, 8'd30, 0, 0);
    check(3'b001, 8'd10, 0, 0);
    check(3'b010, 8'd0, 0, 1);
    check(3'b011, 8'd30, 0, 0);
    check(3'b100, 8'd30, 0, 0);
    check(3'b101, 8'hEB, 0, 0);
    check(3'b110, 8'd40, 0, 0);
    check(3'b111, 8'd10, 0, 0);

    A = 8'hFF;
    B = 8'h01;
    check(3'b000, 8'h00, 1, 1);

    A = 8'h05;
    B = 8'h0A;
    check(3'b001, 8'hFB, 1, 0);

    $display("Simulation completed.");
    $finish;
end

endmodule
