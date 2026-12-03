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
// Description: Implements a 2's complement finder
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module negate(A, out);
  input [31:0] A;
  output [31:0] out;

  // invert bits
  wire [31:0] notA;
  genvar i;
  generate
    for (i = 0; i < 32; i = i + 1) begin
      not(notA[i], A[i]);
    end
  endgenerate

  // add 1 to inverted number
  wire [32:0] c;
  assign c[0] = 1'b1;
  genvar j;
  generate
    for (j = 0; j < 32; j = j + 1) begin
      oneBitAdder BIT(
        .A(notA[j]),
        .B(1'b0),
        .cin(c[j]),
        .out(out[j]),
        .cout(c[j + 1])
      );
    end
  endgenerate
endmodule