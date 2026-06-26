`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:25:59
// Design Name: 
// Module Name: tb_rms_datapath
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


module tb_rms;

    reg clk = 0;
    reg rst = 1;
    reg sample_tick = 0;
    reg [15:0] din = 0;

    wire [31:0] rms_out;

    rms_datapath uut (
        .clk(clk),
        .rst(rst),
        .sample_tick(sample_tick),
        .din(din),
        .rms_out(rms_out)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin
        sample_tick <= ~sample_tick;
        din <= din + 1;
    end

    initial begin
        #20 rst = 0;
        #500;
        $finish;
    end

endmodule
