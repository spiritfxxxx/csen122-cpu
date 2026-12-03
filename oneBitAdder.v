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
// Description: Implements a bit sum calculator
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module oneBitAdder(A, B, cin, cout, out);
  input A, B, cin;
  output cout, out;

  // find sum of bits
  wire s1;
  xor(s1, A, B);
  xor(out, cin, s1);

  // find carry of bits
  wire c1, c2;
  and(c1, cin, s1);
  and(c2, A, B);
  or(cout, c1, c2);
endmodule