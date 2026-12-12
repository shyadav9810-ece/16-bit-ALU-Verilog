`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 12:38:45
// Design Name: 
// Module Name: alu_16bit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



`timescale 1ns / 1ps

module alu_16bit_tb;

reg [15:0] A;
reg [15:0] B;
reg [3:0] sel;

wire [15:0] Y;
wire carry;
wire zero;
wire overflow;
wire negative;
wire div_zero;

integer pass_count;
integer fail_count;

// DUT: Design Under Test

alu_16bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry),
    .zero(zero),
    .overflow(overflow),
    .negative(negative),
    .div_zero(div_zero)
);

// Automatic output checking

task check;
    input [3:0] operation;
    input [15:0] input_a;
    input [15:0] input_b;
    input [15:0] expected;

    begin
        sel = operation;
        A = input_a;
        B = input_b;

        #10;

        if (Y === expected) begin
            $display("PASS: SEL=%b A=%h B=%h Y=%h",
                     sel, A, B, Y);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: SEL=%b A=%h B=%h EXPECTED=%h ACTUAL=%h",
                     sel, A, B, expected, Y);
            fail_count = fail_count + 1;
        end
    end
endtask

// Main test sequence

initial begin

    A = 0;
    B = 0;
    sel = 0;

    pass_count = 0;
    fail_count = 0;

    $display("--------------------------------");
    $display("       16-BIT ALU TESTING");
    $display("--------------------------------");

    // 1. Addition
    check(4'b0000, 16'h000A, 16'h0005, 16'h000F);

    // 2. Subtraction
    check(4'b0001, 16'h000A, 16'h0005, 16'h0005);

    // 3. Multiplication
    check(4'b0010, 16'h0010, 16'h0010, 16'h0100);

    // 4. Division
    check(4'b0011, 16'h0014, 16'h0004, 16'h0005);

    // 5. AND
    check(4'b0100, 16'hF0F0, 16'h0FF0, 16'h00F0);

    // 6. OR
    check(4'b0101, 16'hF0F0, 16'h0FF0, 16'hFFF0);

    // 7. XOR
    check(4'b0110, 16'hF0F0, 16'h0FF0, 16'hFF00);

    // 8. NOT
    check(4'b0111, 16'h0F0F, 16'h0000, 16'hF0F0);

    // 9. NAND
    check(4'b1000, 16'hF0F0, 16'h0FF0, 16'hFF0F);

    // 10. NOR
    check(4'b1001, 16'hF0F0, 16'h0FF0, 16'h000F);

    // 11. XNOR
    check(4'b1010, 16'hF0F0, 16'h0FF0, 16'h00FF);

    // 12. Increment
    check(4'b1011, 16'hFFFF, 16'h0000, 16'h0000);

    // 13. Decrement
    check(4'b1100, 16'h0000, 16'h0000, 16'hFFFF);

    // 14. Left Shift
    check(4'b1101, 16'h8001, 16'h0000, 16'h0002);

    // 15. Right Shift
    check(4'b1110, 16'h0003, 16'h0000, 16'h0001);

    // 16. Comparison
    check(4'b1111, 16'h1234, 16'h1234, 16'h0001);
    
    

    // Additional test: Division by zero
    sel = 4'b0011;
    A = 16'h0010;
    B = 16'h0000;
    #10;

    if (div_zero === 1'b1 && Y === 16'h0000) begin
        $display("PASS: Division by zero detection");
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Division by zero detection");
        fail_count = fail_count + 1;
    end

    // Additional test: Overflow
    sel = 4'b0000;
    A = 16'h7FFF;
    B = 16'h0001;
    #10;

    if (overflow === 1'b1 && Y === 16'h8000) begin
        $display("PASS: Addition overflow detection");
        pass_count = pass_count + 1;
    end
    else begin
        $display("FAIL: Addition overflow detection");
        fail_count = fail_count + 1;
    end

    // Final report

    $display("--------------------------------");
    $display("TOTAL PASS = %0d", pass_count);
    $display("TOTAL FAIL = %0d", fail_count);
    $display("--------------------------------");

    $finish;

end

endmodule
