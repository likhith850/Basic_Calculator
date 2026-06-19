`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.06.2026 14:02:15
// Design Name: 
// Module Name: Basic_Cal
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


module Basic_Cal(
    input [9:0] sw,
    output [7:0] LED
    );
    wire [7:0] addition;
    wire [7:0] subtraction;
    wire [7:0] multiplication;
    wire [7:0] division;
   //data Flow modeling 
    assign addition = sw[7:4] + sw[3:0];// adding 2 4-bit numbers
    assign subtraction = sw[7:4] - sw[3:0];
    assign multiplication = sw[7:4] * sw[3:0];
    assign division = sw[7:4] / sw[3:0];
    
   assign LED = ({8{~sw[9]}} & {8{~sw[8]}} & addition) | ({8{~sw[9]}} & {8{sw[8]}} & subtraction) | ({8{sw[9]}} & {8{~sw[8]}} & multiplication) | ({8{sw[9]}} & {8{sw[8]}} & division);
endmodule
