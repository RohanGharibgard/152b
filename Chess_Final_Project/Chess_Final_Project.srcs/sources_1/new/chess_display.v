`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/30/2026
// Design Name: 
// Module Name: chess_display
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


module chess_display(
    input wire clk,
    input wire [31:0] square_data,
    output wire [31:0] square_addr,
    output reg [3:0] vgaRed = 0,
    output reg [3:0] vgaGreen = 0,
    output reg [3:0] vgaBlue = 0,
    output reg Hsync = 1,
    output reg Vsync = 1
);

    // The board is 480x480, centered on the 640x480 screen
    localparam BOARD_LEFT   = 80;
    localparam BOARD_RIGHT  = 560;
    localparam BOARD_HEIGHT = 480;
    localparam SQUARE_SIZE  = 60;
    localparam H_TOTAL      = 800;
    localparam V_TOTAL      = 525;

    // Piece types, same values as chess.h
    localparam EMPTY  = 3'd0;
    localparam PAWN   = 3'd1;
    localparam KNIGHT = 3'd2;
    localparam BISHOP = 3'd3;
    localparam ROOK   = 3'd4;
    localparam QUEEN  = 3'd5;
    localparam KING   = 3'd6;

    // Colors are {red, green, blue}
    localparam BLACK          = 12'h000;
    localparam LIGHT_SQUARE   = 12'hCA8;
    localparam DARK_SQUARE    = 12'h864;
    localparam SELECTED_COLOR = 12'hFF0;
    localparam LEGAL_COLOR    = 12'h4C4;
    localparam CURSOR_COLOR   = 12'hF9C;

    wire pixel_tick;
    wire [9:0] x;
    wire [9:0] y;
    wire hsync;
    wire vsync;

    vga_controller vga (
        .clk(clk),
        .pixel_tick(pixel_tick),
        .x(x),
        .y(y),
        .hsync(hsync),
        .vsync(vsync)
    );

    // Which square is being drawn, and the pixel position inside that square
    reg [2:0] col = 0;
    reg [2:0] row = 0;
    reg [5:0] square_x = 0;
    reg [5:0] square_y = 0;

    always @(posedge clk) begin
        if (pixel_tick) begin
            if (x == BOARD_LEFT - 1) begin
                col <= 0;
                square_x <= 0;
            end
            else if (square_x == SQUARE_SIZE - 1) begin
                col <= col + 1;
                square_x <= 0;
            end
            else begin
                square_x <= square_x + 1;
            end

            // Move down one line at the end of each line
            if (x == H_TOTAL - 1) begin
                if (y == V_TOTAL - 1) begin
                    row <= 0;
                    square_y <= 0;
                end
                else if (square_y == SQUARE_SIZE - 1) begin
                    row <= row + 1;
                    square_y <= 0;
                end
                else begin
                    square_y <= square_y + 1;
                end
            end
        end
    end

    
    // square's address is (rank * 8 + col) * 4.
    wire [2:0] rank;
    assign rank = 7 - row;
    assign square_addr = {24'b0, rank, col, 2'b00};

    // Fields of the word written by main.c
    wire [2:0] piece_type;
    wire piece_is_black;
    wire is_cursor;
    wire is_selected;
    wire is_legal;

    assign piece_type     = square_data[2:0];
    assign piece_is_black = square_data[3];
    assign is_cursor      = square_data[4];
    assign is_selected    = square_data[5];
    assign is_legal       = square_data[6];

    // Regions of the screen
    wire on_board;
    wire in_piece;

    assign on_board = x >= BOARD_LEFT && x < BOARD_RIGHT && y < BOARD_HEIGHT;

    // Every piece is a 32x32 square
    assign in_piece = square_x >= 14 && square_x < 46 &&
                      square_y >= 14 && square_y < 46;

    // Each piece type has its own color. White pieces use a light shade
    // and black pieces use a dark shade.
    reg [11:0] piece_color;

    always @(*) begin
        if (piece_is_black) begin
            case (piece_type)
                PAWN:    piece_color = 12'h222; // dark gray
                KNIGHT:  piece_color = 12'hA50; // dark orange
                BISHOP:  piece_color = 12'h077; // dark cyan
                ROOK:    piece_color = 12'h008; // dark blue
                QUEEN:   piece_color = 12'h606; // dark purple
                KING:    piece_color = 12'h600; // dark red
                default: piece_color = BLACK;
            endcase
        end
        else begin
            case (piece_type)
                PAWN:    piece_color = 12'hFFF; // white
                KNIGHT:  piece_color = 12'hFB5; // light orange
                BISHOP:  piece_color = 12'h0FF; // light cyan
                ROOK:    piece_color = 12'h48F; // light blue
                QUEEN:   piece_color = 12'hF6F; // light purple
                KING:    piece_color = 12'hF44; // light red
                default: piece_color = BLACK;
            endcase
        end
    end

    // Pick pixel color
    reg [11:0] color;

    always @(*) begin
        if (!on_board) begin
            color = BLACK;
        end
        else if (piece_type != EMPTY && in_piece) begin
            color = piece_color;
        end
        else if (is_selected) begin
            color = SELECTED_COLOR;
        end
        else if (is_cursor) begin
            color = CURSOR_COLOR;
        end
        else if (is_legal) begin
            color = LEGAL_COLOR;
        end
        else if (rank[0] != col[0]) begin
            // a1 (rank 0, col 0) is a dark square
            color = LIGHT_SQUARE;
        end
        else begin
            color = DARK_SQUARE;
        end
    end

    // Register color and sync
    always @(posedge clk) begin
        if (pixel_tick) begin
            vgaRed <= color[11:8];
            vgaGreen <= color[7:4];
            vgaBlue <= color[3:0];
            Hsync <= hsync;
            Vsync <= vsync;
        end
    end

endmodule
