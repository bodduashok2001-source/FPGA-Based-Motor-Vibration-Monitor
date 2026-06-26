`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 21:35:15
// Design Name: 
// Module Name: tb_cbuf_bram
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


module tb_cbuf;

    reg clk = 0;
    reg we = 1;
    reg capture_hold = 0;
    reg [15:0] din = 0;
    wire [15:0] dout;
    wire [9:0] wp;

    cbuf_bram uut (
        .clk(clk),
        .we(we),
        .capture_hold(capture_hold),
        .din(din),
        .dout(dout),
        .wp(wp)
    );

    always #5 clk = ~clk;

    always @(posedge clk) begin
        din <= din + 1;
    end

    initial begin
        #200;

        // Freeze
        capture_hold = 1;

        #200;

        $finish;
    end

endmodule