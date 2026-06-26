`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 21:34:06
// Design Name: 
// Module Name: cbuf_bram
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


module cbuf_bram (
    input wire clk,
    input wire we,
    input wire capture_hold,
    input wire [15:0] din,
    output reg [15:0] dout,
    output reg [9:0] wp
);

    reg [15:0] mem [0:1023];

    initial begin
        wp = 0;
    end

    integer i;
    initial begin
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 0;
    end

    always @(posedge clk) begin
        if (!capture_hold) begin
            if (we) begin
                mem[wp] <= din;
                wp <= wp + 1;
            end
        end
    end

    // FIXED READ
    always @(posedge clk) begin
        dout <= mem[wp - 1];
    end

endmodule
