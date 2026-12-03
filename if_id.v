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
// Description: Implements the IF/ID pipeline
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module if_id(clk, reset, instIn, pcIn, instOut, pcOut);
  input clk, reset;
  input [31:0] instIn;
  input [31:0] pcIn;
  output reg [31:0] instOut;
  output reg [31:0] pcOut;

  // move instruction and PC across pipeline
  always @(negedge clk) begin
    if (reset) begin
      instOut <= 32'b0;
      pcOut <= 32'b0;
    end
    else begin
      instOut <= instIn;
      pcOut <= pcIn;
    end
  end
endmodule