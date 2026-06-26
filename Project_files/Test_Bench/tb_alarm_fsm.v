`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:44:12
// Design Name: 
// Module Name: tb_alarm_fsm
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


module tb_fsm;

    reg clk = 0;
    reg rst = 1;
    reg [15:0] rms_out = 0;
    reg [15:0] threshold = 100;
    reg clear_alarm = 0;

    wire warn, alarm, capture_hold;

    alarm_fsm uut (
        .clk(clk),
        .rst(rst),
        .rms_out(rms_out),
        .threshold(threshold),
        .clear_alarm(clear_alarm),
        .warn(warn),
        .alarm(alarm),
        .capture_hold(capture_hold)
    );

    always #5 clk = ~clk;

    initial begin
        #20 rst = 0;

        // go above threshold
        #20 rms_out = 150;

        // stay high ? trigger latch
        #300;

        // clear alarm
        #50 clear_alarm = 1;

        #20 clear_alarm = 0;

        #100 $finish;
    end

endmodule
