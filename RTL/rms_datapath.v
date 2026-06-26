`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:25:01
// Design Name: 
// Module Name: rms_datapath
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


`timescale 1ns / 1ps

module rms_datapath (
    input wire clk,
    input wire rst,
    input wire sample_tick,
    input wire [15:0] din,
    output reg [15:0] rms_out
);

    reg [31:0] square;
    reg [31:0] sum;
    reg [31:0] old_square;

    reg [31:0] buffer [0:255];
    reg [7:0] ptr;

    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            buffer[i] = 0;
    end

    always @(posedge clk) begin
        if (rst) begin
            sum <= 0;
            square <= 0;
            old_square <= 0;
            ptr <= 0;
            rms_out <= 0;
        end 
        else if (sample_tick) begin

            square <= din * din;
            old_square <= buffer[ptr];
            buffer[ptr] <= square;

            sum <= sum + square - old_square;
            ptr <= ptr + 1;

            rms_out <= sum[23:8];
        end
    end

endmodule