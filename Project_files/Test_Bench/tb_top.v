`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:55:31
// Design Name: 
// Module Name: tb_top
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


module tb_top;

    reg clk = 0;
    reg rst = 1;

    wire alarm_led;
    wire warn_led;
    wire hb_led;

    top uut (
        .clk(clk),
        .rst(rst),
        .alarm_led(alarm_led),
        .warn_led(warn_led),
        .hb_led(hb_led)
    );

    always #5 clk = ~clk;

    initial begin
        #20 rst = 0;

        #2000;

        $finish;
    end

endmodule
