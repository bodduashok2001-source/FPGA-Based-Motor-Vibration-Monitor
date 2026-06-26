`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:19:01
// Design Name: 
// Module Name: sample_gen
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


module sample_gen #(
    parameter SAMPLE_DIV = 10,     // for hardware (4 kHz)
    parameter HB_DIV     = 50  // for hardware (1 Hz)
)(
    input wire clk,
    input wire rst,

    output reg sample_tick,
    output reg hb_1hz
);

    reg [31:0] sample_cnt = 0;
    reg [31:0] hb_cnt = 0;

    always @(posedge clk) begin
        if (rst) begin
            sample_cnt <= 0;
            hb_cnt <= 0;
            sample_tick <= 0;
            hb_1hz <= 0;
        end else begin
            // SAMPLE TICK
            if (sample_cnt == SAMPLE_DIV-1) begin
                sample_cnt <= 0;
                sample_tick <= 1;
            end else begin
                sample_cnt <= sample_cnt + 1;
                sample_tick <= 0;
            end

            // HEARTBEAT
            if (hb_cnt == HB_DIV-1) begin
                hb_cnt <= 0;
                hb_1hz <= 1;
            end else begin
                hb_cnt <= hb_cnt + 1;
                hb_1hz <= 0;
            end
        end
    end

endmodule
