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
// Description: Implements an immediate generator
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module immGen(inst, immOut);
  input [31:0] inst;
  output reg [31:0] immOut;
  wire [3:0] opcode = inst[31:28];

  // change immediate length (+ sign extend) based off of opcode value
  always @(*) begin
    case (opcode)
      4'b1111: immOut = {{10{inst[21]}}, inst[21:0]}; // SVPC -- 22 bit immediate
      4'b0101: immOut = {{16{inst[15]}}, inst[15:0]}; // INC --- 16 bit immediate
      default: immOut = {{22{inst[9]}},  inst[9:0]};  // other - 10 bit immediate
    endcase
  end
endmodule