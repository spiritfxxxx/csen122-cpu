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
// Description: Implements project testbench
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module testbench;

  // inputs
  reg clk, reset;
  CPU cpu (
    .clk(clk),
    .reset(reset)
  );

  // run clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk; 
  end

  // run CPU
  initial begin
    reset = 1;
    #10;
    reset = 0;
    #2500;
    $finish;
  end

endmodule