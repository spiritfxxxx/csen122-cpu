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
// Description: Implements the EX/MEM pipeline
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module ex_mem(clk, reset,
              aluResIn, rtMemIn, rdIn, regWrtIn, memRdIn, memWrtIn, memToRegIn, zeroIn, negIn, branchZIn, branchNIn, jumpMemIn,
              aluResOut, rtMemOut, rdOut, regWrtOut, memRdOut, memWrtOut, memToRegOut, zeroOut, negOut, branchZOut, branchNOut, jumpMemOut);

  input clk, reset;
  input [31:0] aluResIn, rtMemIn;
  input [5:0] rdIn;
  input regWrtIn, memRdIn, memWrtIn, memToRegIn, zeroIn, negIn;
  input branchZIn, branchNIn, jumpMemIn;

  output reg [31:0] aluResOut, rtMemOut;
  output reg [5:0] rdOut;
  output reg regWrtOut, memRdOut, memWrtOut, memToRegOut, zeroOut, negOut;
  output reg branchZOut, branchNOut, jumpMemOut;

  // update parameters on clock rotation
  always @(negedge clk) begin
    if (reset) begin
      aluResOut <= 0; rtMemOut <= 0; rdOut <= 0;
      regWrtOut <= 0; memRdOut <= 0; memWrtOut <= 0; memToRegOut <= 0; zeroOut <= 0; negOut <= 0;
      branchZOut <= 0; branchNOut <= 0; jumpMemOut <= 0;
    end
    else begin
      aluResOut <= aluResIn;
      rtMemOut <= rtMemIn;
      rdOut <= rdIn;
      regWrtOut <= regWrtIn;
      memRdOut <= memRdIn;
      memWrtOut <= memWrtIn;
      memToRegOut <= memToRegIn;
      zeroOut <= zeroIn;
      negOut <= negIn;
      branchZOut <= branchZIn;
      branchNOut <= branchNIn;
      jumpMemOut <= jumpMemIn;
    end
  end
endmodule