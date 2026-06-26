`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 21:18:46
// Design Name: 
// Module Name: tb_stim_bram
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


module tb;

    reg clk = 0;
    reg [9:0] addr = 0;
    wire [15:0] dout;

    stim_bram uut (
        .clk(clk),
        .addr(addr),
        .dout(dout)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin
        addr <= addr + 1;
    end

    initial begin
        #2000;
        $finish;
    end

endmodule
