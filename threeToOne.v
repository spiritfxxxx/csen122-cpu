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
// Description: Implements a 3 to 1 multiplexer
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module threeToOne(B, negB, sel, out);
  input [31:0] B, negB;
  input [1:0] sel;
  output [31:0] out;

  wire notS1, notS0;
  not(notS1, sel[1]);
  not(notS0, sel[0]);

  // find which value of B to use
  genvar i;
  generate
    for (i = 0; i < 32; i = i + 1) begin
      wire o1, o2, o3;
      and(o1, notS1, notS0, B[i]);      // 00 --> B
      and(o2, notS1, sel[0], 1'b0);     // 01 --> 0
      and(o3, sel[1], notS0, negB[i]);  // 10 --> -B
      or(out[i], o1, o2, o3);
    end
  endgenerate
endmodule