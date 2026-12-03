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
// Description: Implements PC counter
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module PC(clk, reset, pcIn, pcOut);
  input clk, reset;
  input [31:0] pcIn;
  output reg [31:0] pcOut;

  // update PC on clock rotation
  always @(negedge clk) begin
    if (reset) pcOut <= 32'b0;
    else pcOut <= pcIn;
  end
endmodule