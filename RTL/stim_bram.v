`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.04.2026 21:16:54
// Design Name: 
// Module Name: stim_bram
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


module stim_bram (
    input wire clk,
    input wire [9:0] addr,
    output reg [15:0] dout
);

    reg [15:0] mem [0:1023];

    integer i;
    initial begin
        // initialize to zero (safe)
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 0;

        // load file
        $readmemh("stim.mem", mem);
    end

    always @(posedge clk) begin
        dout <= mem[addr];
    end

endmodule
