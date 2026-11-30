`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026
// Design Name: 
// Module Name: vga_controller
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


module vga_controller(
    input wire clk,
    output reg pixel_tick = 0,
    output reg [9:0] x = 0,
    output reg [9:0] y = 0,
    output wire hsync,
    output wire vsync
);

    // 640x480 at 60 Hz
    localparam H_SYNC_START = 656;
    localparam H_SYNC_END   = 752;
    localparam H_TOTAL      = 800;

    localparam V_SYNC_START = 490;
    localparam V_SYNC_END   = 492;
    localparam V_TOTAL      = 525;

    reg [1:0] cnt = 0;

    always @(posedge clk) begin
        if (cnt == 3) begin
            cnt <= 0;
            pixel_tick <= 1;
        end
        else begin
            cnt <= cnt + 1;
            pixel_tick <= 0;
        end
    end

    always @(posedge clk) begin
        if (pixel_tick) begin
            if (x == H_TOTAL - 1) begin
                x <= 0;

                if (y == V_TOTAL - 1) begin
                    y <= 0;
                end
                else begin
                    y <= y + 1;
                end
            end
            else begin
                x <= x + 1;
            end
        end
    end

    assign hsync = !(x >= H_SYNC_START && x < H_SYNC_END);
    assign vsync = !(y >= V_SYNC_START && y < V_SYNC_END);

endmodule
