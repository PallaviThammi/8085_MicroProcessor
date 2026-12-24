`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 20:51:07
// Design Name: 
// Module Name: regfile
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

// 8085 register file (v1)
// 8 slots, using the real 8085 register codes:
//   0=B 1=C 2=D 3=E 4=H 5=L 6=M (memory, not a register) 7=A
// 1 write port, 2 read ports (the ALU needs two operands).
module regfile (
    input        clk, rst,
    input        we,              // write enable
    input  [2:0] waddr,
    input  [7:0] wdata,
    input  [2:0] raddr1, raddr2,
    output [7:0] rdata1, rdata2
);
    reg [7:0] r [0:7];
    integer i;
    
    initial begin
    for (i = 0; i < 8; i = i + 1) r[i] = 8'h00;
    end
    always @(posedge clk) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) r[i] <= 8'h00;
        end else if (we && waddr != 3'd6) begin   // slot 6 (M) is never written
            r[waddr] <= wdata;
        end
    end

    assign rdata1 = r[raddr1];    // reads are instant (no clock needed)
    assign rdata2 = r[raddr2];
endmodule
