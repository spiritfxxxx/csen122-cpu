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
// Description: Implements the ID/EX pipeline
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module id_ex(clk, reset,
             pcIn, rsMemIn, rtMemIn, immIn, rdIn, rsIn, rtIn, regWrtIn, memRdIn, memWrtIn, memToRegIn, aluSrcIn, branchZIn, branchNIn, jumpMemIn, addIn, negIn, subIn,
             pcOut, rsMemOut, rtMemOut, immOut, rdOut, rsOut, rtOut, regWrtOut, memRdOut, memWrtOut, memToRegOut, aluSrcOut, branchZOut, branchNOut, jumpMemOut, addOut, negOut, subOut);
  
  input clk, reset;
  input [31:0] pcIn, rsMemIn, rtMemIn, immIn;
  input [5:0] rdIn, rsIn, rtIn;
  input regWrtIn, memRdIn, memWrtIn, memToRegIn;
  input aluSrcIn, branchZIn, branchNIn, jumpMemIn;
  input addIn, negIn, subIn;

  output reg [31:0] pcOut, rsMemOut, rtMemOut, immOut;
  output reg [5:0] rdOut, rsOut, rtOut;
  output reg regWrtOut, memRdOut, memWrtOut, memToRegOut;
  output reg aluSrcOut, branchZOut, branchNOut, jumpMemOut;
  output reg addOut, negOut, subOut;

  // update parameters on clock rotation
  always @(negedge clk) begin
    if (reset) begin
      pcOut <= 0; rsMemOut <= 0; rtMemOut <= 0; immOut <= 0;
      rdOut <= 0; rsOut <= 0; rtOut <= 0;
      regWrtOut <= 0; memRdOut <= 0; memWrtOut <= 0; memToRegOut <= 0;
      aluSrcOut <= 0; branchZOut <= 0; branchNOut <= 0; jumpMemOut <= 0;
      addOut <= 0; negOut <= 0; subOut <= 0;
    end
    else begin
      pcOut <= pcIn;
      rsMemOut <= rsMemIn;
      rtMemOut <= rtMemIn;
      immOut <= immIn;
      rdOut <= rdIn;
      rsOut <= rsIn;
      rtOut <= rtIn;
      regWrtOut <= regWrtIn;
      memRdOut <= memRdIn;
      memWrtOut <= memWrtIn;
      memToRegOut <= memToRegIn;
      aluSrcOut <= aluSrcIn;
      branchZOut <= branchZIn;
      branchNOut <= branchNIn;
      jumpMemOut <= jumpMemIn;
      addOut <= addIn;
      negOut <= negIn;
      subOut <= subIn;
    end
  end
endmodule