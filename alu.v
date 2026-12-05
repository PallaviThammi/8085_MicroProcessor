`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 15:17:36
// Design Name: 
// Module Name: alu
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

// Simple 8085 ALU (v1): 7 operations, S/Z/P/CY flags.
// AC, ADC/SBB, rotates, CMA get added later.
module alu (
    input  [7:0] a, b,
    input  [2:0] op,
    output reg [7:0] y,
    output reg   cy,
    output       s, z, p
);
    localparam ADD=0, SUB=1, AND_=2, OR_=3, XOR_=4, INR=5, DCR=6;

    reg [8:0] t;   // 9 bits so bit 8 catches carry / borrow

    always @* begin
        t = 9'd0; y = 8'd0; cy = 1'b0;
        case (op)
            ADD:  begin t = {1'b0, a} + {1'b0, b}; y = t[7:0]; cy = t[8]; end
            SUB:  begin t = {1'b0, a} - {1'b0, b}; y = t[7:0]; cy = t[8]; end // cy = borrow
            AND_: y = a & b;
            OR_:  y = a | b;
            XOR_: y = a ^ b;
            INR:  y = a + 8'd1;
            DCR:  y = a - 8'd1;
            default: y = 8'd0;
        endcase
    end
    assign s=y[7];        // sign
    assign z=(y == 8'd0); // zero
    assign p=~^y;         // 1 = even parity
endmodule
