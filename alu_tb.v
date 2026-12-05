`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 15:18:19
// Design Name: 
// Module Name: alu_tb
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

module alu_tb;
    reg  [7:0] a, b;  
    reg [2:0] op;
    wire [7:0] y;     
    wire cy, s, z, p;
    integer errors = 0;

    alu dut (
    .a(a), 
    .b(b), 
    .op(op), 
    .y(y), 
    .cy(cy), 
    .s(s), 
    .z(z), 
    .p(p));

    task chk(input [2:0] o, input [7:0] ia, ib, input [7:0] ey, input ecy);
        begin
            op = o; a = ia; b = ib; #1;
            if (y !== ey || cy !== ecy) begin
                errors = errors + 1;
                $display("FAIL op=%0d a=%h b=%h -> y=%h cy=%b (exp %h %b)", o, ia, ib, y, cy, ey, ecy);
            end
        end
    endtask

    initial begin
        chk(0, 8'h10, 8'h20, 8'h30, 0);  // ADD
        chk(0, 8'hFF, 8'h01, 8'h00, 1);  // ADD with carry
        chk(1, 8'h05, 8'h03, 8'h02, 0);  // SUB
        chk(1, 8'h03, 8'h05, 8'hFE, 1);  // SUB with borrow
        chk(2, 8'hF0, 8'h0F, 8'h00, 0);  // AND
        chk(3, 8'hF0, 8'h0F, 8'hFF, 0);  // OR
        chk(4, 8'hAA, 8'hFF, 8'h55, 0);  // XOR
        chk(5, 8'h0F, 8'h00, 8'h10, 0);  // INR
        chk(6, 8'h10, 8'h00, 8'h0F, 0);  // DCR

        if (errors == 0) $display("ALL PASS");
        else             $display("%0d FAILED", errors);
        $finish;
    end
endmodule
