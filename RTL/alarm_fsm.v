`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:43:13
// Design Name: 
// Module Name: alarm_fsm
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


module alarm_fsm (
    input wire clk,
    input wire rst,
    input wire [15:0] rms_out,
    input wire [15:0] threshold,
    input wire clear_alarm,

    output reg warn,
    output reg alarm,
    output reg capture_hold
);

    reg [1:0] state;
    reg [11:0] dwell_cnt;

    parameter NORMAL  = 2'b00;
    parameter WARN    = 2'b01;
    parameter LATCHED = 2'b10;
    parameter HOLD    = 2'b11;

    parameter DWELL_LIMIT = 20; // for simulation

    always @(posedge clk) begin
        if (rst) begin
            state <= NORMAL;
            warn <= 0;
            alarm <= 0;
            capture_hold <= 0;
            dwell_cnt <= 0;
        end else begin

            // ? DEFAULTS (VERY IMPORTANT)
            warn <= 0;
            capture_hold <= 0;

            case (state)

                NORMAL: begin
                    alarm <= 0;
                    dwell_cnt <= 0;

                    if (rms_out > threshold)
                        state <= WARN;
                end

                WARN: begin
                    warn <= 1;
                    alarm <= 0;

                    if (rms_out <= threshold) begin
                        state <= NORMAL;
                        dwell_cnt <= 0;
                    end else if (dwell_cnt >= DWELL_LIMIT) begin
                        state <= LATCHED;
                    end else begin
                        dwell_cnt <= dwell_cnt + 1;
                    end
                end

                LATCHED: begin
                    alarm <= 1;
                    capture_hold <= 1;   // one-cycle pulse
                    state <= HOLD;
                end

                HOLD: begin
                    alarm <= 1;

                    if (clear_alarm) begin
                        state <= NORMAL;
                    end
                end

                default: state <= NORMAL;

            endcase
        end
    end

endmodule