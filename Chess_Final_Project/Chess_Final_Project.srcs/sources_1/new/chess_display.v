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
    localparam WHITE_PIECE    = 12'hFFF;
    localparam BLACK_PIECE    = 12'h000;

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

    // Every piece is drawn in a 32x32 area in the middle of its square
    assign in_piece = square_x >= 14 && square_x < 46 &&
                      square_y >= 14 && square_y < 46;

    // Piece shapes: 8x8 pixels drawn 4x larger. Bit 7 is the leftmost pixel.
    reg [7:0] shape_row;
    wire [2:0] shape_y;
    wire [2:0] shape_x;
    wire shape_pixel;

    // Position inside the shape (the piece starts 14 pixels into the square)
    assign shape_y = (square_y - 6'd14) >> 2;
    assign shape_x = (square_x - 6'd14) >> 2;

    always @(*) begin
        case ({piece_type, shape_y})
            // Pawn
            {PAWN, 3'd0}:   shape_row = 8'b00000000;
            {PAWN, 3'd1}:   shape_row = 8'b00011000;
            {PAWN, 3'd2}:   shape_row = 8'b00111100;
            {PAWN, 3'd3}:   shape_row = 8'b00111100;
            {PAWN, 3'd4}:   shape_row = 8'b00011000;
            {PAWN, 3'd5}:   shape_row = 8'b00111100;
            {PAWN, 3'd6}:   shape_row = 8'b01111110;
            {PAWN, 3'd7}:   shape_row = 8'b01111110;
            // Knight (faces left)
            {KNIGHT, 3'd0}: shape_row = 8'b00110000;
            {KNIGHT, 3'd1}: shape_row = 8'b00111100;
            {KNIGHT, 3'd2}: shape_row = 8'b01111110;
            {KNIGHT, 3'd3}: shape_row = 8'b11111110;
            {KNIGHT, 3'd4}: shape_row = 8'b00001110;
            {KNIGHT, 3'd5}: shape_row = 8'b00011110;
            {KNIGHT, 3'd6}: shape_row = 8'b00111100;
            {KNIGHT, 3'd7}: shape_row = 8'b01111110;
            // Bishop
            {BISHOP, 3'd0}: shape_row = 8'b00011000;
            {BISHOP, 3'd1}: shape_row = 8'b00111100;
            {BISHOP, 3'd2}: shape_row = 8'b01110110;
            {BISHOP, 3'd3}: shape_row = 8'b01101110;
            {BISHOP, 3'd4}: shape_row = 8'b00111100;
            {BISHOP, 3'd5}: shape_row = 8'b00011000;
            {BISHOP, 3'd6}: shape_row = 8'b00111100;
            {BISHOP, 3'd7}: shape_row = 8'b01111110;
            // Rook
            {ROOK, 3'd0}:   shape_row = 8'b00000000;
            {ROOK, 3'd1}:   shape_row = 8'b01011010;
            {ROOK, 3'd2}:   shape_row = 8'b01111110;
            {ROOK, 3'd3}:   shape_row = 8'b00111100;
            {ROOK, 3'd4}:   shape_row = 8'b00111100;
            {ROOK, 3'd5}:   shape_row = 8'b00111100;
            {ROOK, 3'd6}:   shape_row = 8'b01111110;
            {ROOK, 3'd7}:   shape_row = 8'b01111110;
            // Queen
            {QUEEN, 3'd0}:  shape_row = 8'b00011000;
            {QUEEN, 3'd1}:  shape_row = 8'b10011001;
            {QUEEN, 3'd2}:  shape_row = 8'b11011011;
            {QUEEN, 3'd3}:  shape_row = 8'b01111110;
            {QUEEN, 3'd4}:  shape_row = 8'b00111100;
            {QUEEN, 3'd5}:  shape_row = 8'b00011000;
            {QUEEN, 3'd6}:  shape_row = 8'b00111100;
            {QUEEN, 3'd7}:  shape_row = 8'b01111110;
            // King
            {KING, 3'd0}:   shape_row = 8'b00011000;
            {KING, 3'd1}:   shape_row = 8'b01111110;
            {KING, 3'd2}:   shape_row = 8'b00011000;
            {KING, 3'd3}:   shape_row = 8'b00111100;
            {KING, 3'd4}:   shape_row = 8'b01111110;
            {KING, 3'd5}:   shape_row = 8'b00111100;
            {KING, 3'd6}:   shape_row = 8'b00111100;
            {KING, 3'd7}:   shape_row = 8'b01111110;
            default:        shape_row = 8'b00000000;
        endcase
    end

    assign shape_pixel = shape_row[7 - shape_x];

    // Pick pixel color
    reg [11:0] color;

    always @(*) begin
        if (!on_board) begin
            color = BLACK;
        end
        else if (piece_type != EMPTY && in_piece && shape_pixel) begin
            color = piece_is_black ? BLACK_PIECE : WHITE_PIECE;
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
