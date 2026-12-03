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
// Description: Implements an ALU
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module ALU(A, B, add, neg, sub, out, Z, N);
  input [31:0] A, B; 
  input add, neg, sub;
  output [31:0] out;
  output Z, N;

  // only care about 0 5 6 7
  // a n s
  // 0 0 0    +A +B
  // 1 0 1    +A -B
  // 1 1 0    -A 0
  // 1 1 1    +A 0

  // aka neg sub --> 10 = -A, everything else = A
  // aka add neg --> 00 = B, 11 = -B, everything else = 0

  // negate A and B (used later)
  wire [31:0] negA, negB;
  negate nega(A, negA);
  negate negb(B, negB);

  // find value of A to use
  wire [31:0] muxA;
  wire notSub, selA;
  not(notSub, sub);
  and(selA, neg, notSub);

  twoToOne twotoone(
    .A(A),
    .negA(negA),
    .sel(selA),
    .out(muxA)
  );

  // find value of B to use
  wire [31:0] muxB;
  wire [1:0] selB;
  assign selB = {add, neg};

  threeToOne threetoone(
    .B(B),
    .negB(negB),
    .sel(selB),
    .out(muxB)
  );

  // full add A and B
  wire cout;
  fullAdder fulladder(
    .A(muxA),
    .B(muxB),
    .cout(cout),
    .sum(out)
  );

  // assign flag values
  assign Z = (out == 32'b0);
  assign N = out[31];
endmodule