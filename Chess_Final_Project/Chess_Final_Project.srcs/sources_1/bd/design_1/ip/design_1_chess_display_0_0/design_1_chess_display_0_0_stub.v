// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Wed Dec  2 02:06:15 2026
// Host        : Wind running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               C:/work/chess/Chess_Final_Project/Chess_Final_Project.srcs/sources_1/bd/design_1/ip/design_1_chess_display_0_0/design_1_chess_display_0_0_stub.v
// Design      : design_1_chess_display_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "chess_display,Vivado 2018.2" *)
module design_1_chess_display_0_0(clk, square_data, square_addr, vgaRed, vgaGreen, 
  vgaBlue, Hsync, Vsync)
/* synthesis syn_black_box black_box_pad_pin="clk,square_data[31:0],square_addr[31:0],vgaRed[3:0],vgaGreen[3:0],vgaBlue[3:0],Hsync,Vsync" */;
  input clk;
  input [31:0]square_data;
  output [31:0]square_addr;
  output [3:0]vgaRed;
  output [3:0]vgaGreen;
  output [3:0]vgaBlue;
  output Hsync;
  output Vsync;
endmodule
