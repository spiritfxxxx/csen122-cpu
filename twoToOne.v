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
// Description: Implements a 2 to 1 multiplexer
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module twoToOne(A, negA, sel, out);
  input [31:0] A, negA;
  input sel;
  output [31:0] out;

  wire notS;
  not(notS, sel);

  // find which value of A to use
  genvar i;
  generate
    for (i = 0; i < 32; i = i + 1) begin
      wire o1, o2;
      and(o1, notS, A[i]);   // 0 --> A
      and(o2, sel, negA[i]); // 1 --> -A
      or(out[i], o1, o2);
    end
  endgenerate
endmodule