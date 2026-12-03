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
// Description: Implements data memory storage
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module dataMem(clk, rd, wrt, address, dataIn, dataOut);
  input clk, rd, wrt;
  input [31:0] address, dataIn;
  output reg [31:0] dataOut;

  // data memory
  reg [31:0] data[65535:0];
  
  // set initial data memory to 0
  integer i;
  initial begin
    for (i = 0; i < 65536; i = i + 1) begin
      data[i] = 32'b0;
    end
  end

  // update data memory on clock rotation
  always @(posedge clk) begin
    if (wrt) data[address[15:0]] <= dataIn; // write data memory in
    if (rd) dataOut <= data[address[15:0]]; // read data memory out
  end
endmodule