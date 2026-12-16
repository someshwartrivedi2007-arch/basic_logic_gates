`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.12.2026 13:29:34
// Design Name: 
// Module Name: half_adder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module half_adder(
input A,
input B,
output SUM,
output CARRY
    );
  sum_halfadder S1(
  .A(A),
  .B(B),
  .SUM(SUM)
  );
  carry_adder C1(
    .A(A),
    .B(B),
    .CARRY(CARRY)
);
endmodule
