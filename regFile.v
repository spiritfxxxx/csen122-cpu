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
// Description: Implements register file storage
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module regFile(clk, wrt, rd, rs, rt, dataIn, rsOut, rtOut);
  input clk, wrt;
  input [5:0] rd, rs, rt;
  input [31:0] dataIn;
  output [31:0] rsOut, rtOut;

  // register data
  reg [31:0] regs[63:0];
  
  // set initial register data to 0
  integer i;
  initial begin
    for (i = 0; i < 64; i = i + 1) begin
      regs[i] = 32'b0;
    end
  end

  // update registers on clock rotation
  always @(posedge clk) begin
    if (wrt) regs[rd] <= dataIn;
  end
    
  // take memory back out
  assign rsOut = regs[rs];
  assign rtOut = regs[rt];
endmodule