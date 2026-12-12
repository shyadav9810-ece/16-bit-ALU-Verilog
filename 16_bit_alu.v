`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.11.2026 12:21:59
// Design Name: 
// Module Name: 16_bit_alu
// Project Name: 
// Target Devices: 
// Tool Versions: Design and Functional Simulation of a 16-Bit ALU Using Verilog HD
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////



module alu_16bit (
    input  wire [15:0] A,
    input  wire [15:0] B,
    input  wire [3:0]  sel,

    output reg  [15:0] Y,
    output reg         carry,
    output reg         zero,
    output reg         overflow,
    output reg         negative,
    output reg         div_zero
);

reg [16:0] temp;
reg [31:0] product;
always @(*) begin
product = 32'b0;
    Y        = 16'b0;
    carry    = 1'b0;
    overflow = 1'b0;
    div_zero = 1'b0;
    temp     = 17'b0;

    case(sel)

        4'b0000: begin
            temp = {1'b0,A} + {1'b0,B};
            Y = temp[15:0];
            carry = temp[16];
            overflow = (~(A[15] ^ B[15])) &
                       (Y[15] ^ A[15]);
        end

        4'b0001: begin
            Y = A - B;
            carry = (A >= B);
            overflow = (A[15] ^ B[15]) &
                       (Y[15] ^ A[15]);
        end

       4'b0010: begin
    product = A * B;
    Y = product[15:0];
    carry = |product[31:16];
end

        4'b0011: begin
            if (B != 0)
                Y = A / B;
            else
                div_zero = 1'b1;
        end

        4'b0100: Y = A & B;

        4'b0101: Y = A | B;

        4'b0110: Y = A ^ B;

        4'b0111: Y = ~A;

        4'b1000: Y = ~(A & B);

        4'b1001: Y = ~(A | B);

        4'b1010: Y = ~(A ^ B);

        4'b1011: begin
            Y = A + 1'b1;
            carry = (A == 16'hFFFF);
        end

        4'b1100: begin
            Y = A - 1'b1;
            carry = (A != 0);
        end

        4'b1101: begin
            Y = A << 1;
            carry = A[15];
        end

        4'b1110: begin
            Y = A >> 1;
            carry = A[0];
        end

        4'b1111: begin
            Y = (A == B) ? 16'd1 : 16'd0;
        end

        default: Y = 16'b0;

    endcase

    zero = (Y == 16'b0);
    negative = Y[15];

end

endmodule
