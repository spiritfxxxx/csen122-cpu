`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: Santa Clara University
// Engineer: Terence Zhou
//
// Create Date:
// Design Name: Final Project
// Module Name: project
// Project Name: project
// Target Devices:
// Tool Versions:
// Description: Implements a full adder
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module fullAdder(A, B, cout, sum);
  input [31:0] A, B;
  output cout;
  output [31:0] sum;

  wire [32:0] c;
  assign c[0] = 1'b0;

  // add bit 1 + bit 2 + carry for all bits
  genvar i;
  generate
    for (i = 0; i < 32; i = i + 1) begin
      oneBitAdder BIT(
        .A(A[i]),
        .B(B[i]),
        .cin(c[i]),
        .out(sum[i]),
        .cout(c[i + 1])
      );
    end
  endgenerate
  
  // get value of carry out
  assign cout = c[32];
endmodule