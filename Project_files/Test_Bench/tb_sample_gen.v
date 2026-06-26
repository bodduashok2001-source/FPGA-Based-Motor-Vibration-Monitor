`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:20:08
// Design Name: 
// Module Name: tb_sample_gen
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


module tb_sample_gen;

    reg clk = 0;
    reg rst = 1;

    wire sample_tick;
    wire hb_1hz;

    sample_gen #(
        .SAMPLE_DIV(10),
        .HB_DIV(50)
    ) uut (
        .clk(clk),
        .rst(rst),
        .sample_tick(sample_tick),
        .hb_1hz(hb_1hz)
    );

    always #5 clk = ~clk;

    initial begin
        #20 rst = 0;

        #500;

        $finish;
    end

endmodule
