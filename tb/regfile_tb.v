`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 20:51:58
// Design Name: 
// Module Name: regfile_tb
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

module regfile_tb;
    reg  clk = 0, rst, we;
    reg  [2:0] waddr, raddr1, raddr2;
    reg  [7:0] wdata;
    wire [7:0] rdata1, rdata2;
    integer errors = 0;

    regfile dut (
    .clk(clk), 
    .rst(rst), 
    .we(we), 
    .waddr(waddr), 
    .wdata(wdata),
    .raddr1(raddr1), 
    .raddr2(raddr2), 
    .rdata1(rdata1), 
    .rdata2(rdata2));

    always #5 clk = ~clk;

    task write(input [2:0] a, input [7:0] d);
        begin
            @(negedge clk); we = 1; waddr = a; wdata = d;
            @(negedge clk); we = 0;
        end
    endtask

    task chk(input [2:0] a, input [7:0] e);
        begin
            raddr1 = a; raddr2 = a; #1;
            if (rdata1 !== e || rdata2 !== e) begin
                errors = errors + 1;
                $display("FAIL reg %0d: got %h/%h, expected %h", a, rdata1, rdata2, e);
            end
        end
    endtask

    initial begin
        rst = 1; we = 0; waddr = 0; wdata = 0; raddr1 = 0; raddr2 = 0;
        @(negedge clk); @(negedge clk); rst = 0;

        write(3'd0, 8'h11);  // B
        write(3'd1, 8'h22);  // C
        write(3'd7, 8'hAA);  // A
        chk(3'd0, 8'h11);
        chk(3'd1, 8'h22);
        chk(3'd7, 8'hAA);

        write(3'd6, 8'hFF);  // M is not a register: write ignored
        chk(3'd6, 8'h00);

        @(negedge clk); we = 0; waddr = 3'd0; wdata = 8'h99;  // we=0: no write
        @(posedge clk); #1;
        chk(3'd0, 8'h11);

        rst = 1; @(posedge clk); #1; rst = 0;                 // reset clears all
        chk(3'd0, 8'h00);
        chk(3'd7, 8'h00);

        if (errors == 0) $display("ALL PASS");
        else             $display("%0d FAILED", errors);
        $finish;
    end
endmodule
