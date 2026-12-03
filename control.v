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
// Description: Implements a control unit
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module control(opcode, regWrt, memRd, memWrt, memToReg, aluSrc, branchZ, branchN, jumpMem, add, neg, sub);
  input [3:0] opcode;
  output reg regWrt, memRd, memWrt, memToReg;
  output reg branchZ, branchN, jumpMem, aluSrc;
  output reg add, neg, sub;

  always @(*) begin
    regWrt = 0; memRd = 0; memWrt = 0; memToReg = 0;
    branchZ = 0; branchN = 0; jumpMem = 0; aluSrc = 0;
    add = 0; neg = 0; sub = 0;

    // run operation based off of opcode value
    case (opcode)
      // NOP 0000: do nothing (010)
      4'b0000: begin add = 0; neg = 1; sub = 0; end

      // ADD 0100: add (000)
      4'b0100: begin add = 0; neg = 0; sub = 0; regWrt = 1; end

      // SUB 0111: subtract (101)
      4'b0111: begin add = 1; neg = 0; sub = 1; regWrt = 1; end

      // NEG 0110: negate (110)
      4'b0110: begin add = 1; neg = 1; sub = 0; regWrt = 1; end

      // INC 0101: increment (000)
      4'b0101: begin add = 0; neg = 0; sub = 0; regWrt = 1; aluSrc = 1; end

      // SVPC
      4'b1111: begin add = 0; neg = 0; sub = 0; regWrt = 1; aluSrc = 1; end

      // LD 1110: load/pass A (111)
      4'b1110: begin add = 1; neg = 1; sub = 1; regWrt = 1; memRd = 1; memToReg = 1; end

      // ST 0011: store/pass A (111)
      4'b0011: begin add = 1; neg = 1; sub = 1; memWrt = 1; end

      // JM 1000: jump/pass A (111)
      4'b1000: begin add = 1; neg = 1; sub = 1; jumpMem = 1; end

      // BRZ 1001: branch = 0 (010)
      4'b1001: begin add = 0; neg = 1; sub = 0; branchZ = 1; end

      // BRN 1011: branch = negative (010)
      4'b1011: begin add = 0; neg = 1; sub = 0; branchN = 1; end
    endcase
  end
endmodule