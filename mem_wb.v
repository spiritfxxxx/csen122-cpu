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
// Description: Implements the MEM/WB pipeline
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module mem_wb(clk, reset,
              memIn, aluResIn, rdIn, regWrtIn, memToRegIn,
              memOut, aluResOut, rdOut, regWrtOut, memToRegOut);

  input clk, reset;
  input [31:0] memIn, aluResIn;
  input [5:0] rdIn;
  input regWrtIn, memToRegIn;

  output reg [31:0] memOut, aluResOut;
  output reg [5:0] rdOut;
  output reg regWrtOut, memToRegOut;

  // update parameters on clock rotation
  always @(negedge clk) begin
    if (reset) begin
      memOut <= 32'b0; aluResOut <= 32'b0;
      rdOut <= 6'b0;
      regWrtOut <= 0; memToRegOut <= 0;
    end
    else begin
      memOut <= memIn;
      aluResOut <= aluResIn;
      rdOut <= rdIn;
      regWrtOut <= regWrtIn;
      memToRegOut <= memToRegIn;
    end
  end
endmodule