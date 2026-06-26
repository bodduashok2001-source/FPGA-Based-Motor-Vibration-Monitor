`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 22:54:34
// Design Name: 
// Module Name: top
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

module top (
    input wire clk,
    input wire rst,

    output wire alarm_led,
    output wire warn_led,
    output wire hb_led,
    output wire [4:0] rms_led
);

    wire [15:0] stim_data;
    wire [15:0] cbuf_out;
    wire [9:0]  addr;
    wire [9:0]  wp;

    wire sample_tick;
    wire hb_1hz;

    wire [15:0] rms_out;

    wire warn;
    wire alarm;
    wire capture_hold;

    wire enable;
    wire clear_alarm;
    wire readout_enable;
    wire [15:0] threshold;
    wire [11:0] dwell_limit;

    wire [1:0] fsm_state_dummy = {1'b0, warn};
    wire alarm_latched = alarm;

    reg [9:0] addr_cnt;

    always @(posedge clk) begin
        if (rst)
            addr_cnt <= 0;
        else if (sample_tick)
            addr_cnt <= addr_cnt + 1;
    end

    assign addr = addr_cnt;

    stim_bram u_stim (
        .clk(clk),
        .addr(addr),
        .dout(stim_data)
    );

    cbuf_bram u_cbuf (
        .clk(clk),
        .we(sample_tick),
        .capture_hold(capture_hold),
        .din(stim_data),
        .dout(cbuf_out),
        .wp(wp)
    );

    sample_gen #(
        .SAMPLE_DIV(5000000),
        .HB_DIV(100000000)
    ) u_sample (
        .clk(clk),
        .rst(rst),
        .sample_tick(sample_tick),
        .hb_1hz(hb_1hz)
    );

    rms_datapath u_rms (
        .clk(clk),
        .rst(rst),
        .sample_tick(sample_tick),
        .din(cbuf_out),
        .rms_out(rms_out)
    );

    alarm_fsm u_fsm (
        .clk(clk),
        .rst(rst),
        .rms_out(rms_out),
        .threshold(threshold),
        .clear_alarm(clear_alarm),
        .warn(warn),
        .alarm(alarm),
        .capture_hold(capture_hold)
    );

    assign alarm_led = alarm;
    assign warn_led  = warn;
    assign hb_led    = hb_1hz;
    assign rms_led   = rms_out[15:11];

    ila_0 ila_inst (
        .clk(clk),

        .probe0(sample_tick),
        .probe1(stim_data),
        .probe2(rms_out),
        .probe3(threshold),
        .probe4(fsm_state_dummy),
        .probe5(12'd0),
        .probe6(alarm_latched),
        .probe7(wp)
    );

    vio_0 vio_inst (
        .clk(clk),

        .probe_in0(rms_out),
        .probe_in1(fsm_state_dummy),
        .probe_in2(alarm_latched),
        .probe_in3(wp),

        .probe_out0(enable),
        .probe_out1(clear_alarm),
        .probe_out2(readout_enable),
        .probe_out3(threshold),
        .probe_out4(dwell_limit)
    );

endmodule