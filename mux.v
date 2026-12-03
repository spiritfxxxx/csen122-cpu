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
// Description: Implements a multiplexer
//
// Dependencies:
//
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//
//////////////////////////////////////////////////////////////////////////////////

module mux(a, b, c, d, s1, s0, y);
   
    // define inputs, variables, and output
    input a, b, c, d, s1, s0;
    wire not_s0, not_s1, y1, y2, y3, y4;
    output y;
   
    // simulate mux for changing inputs
    not(not_s0, s0);
    not(not_s1, s1);
   
    and(y1, a, not_s1, not_s0);
    and(y2, b, not_s1, s0);
    and(y3, c, s1, not_s0);
    and(y4, d, s1, s0);
   
    or(y, y1, y2, y3, y4);
   
endmodule