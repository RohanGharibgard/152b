// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
// Date        : Wed Dec  2 02:06:15 2026
// Host        : Wind running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               C:/work/chess/Chess_Final_Project/Chess_Final_Project.srcs/sources_1/bd/design_1/ip/design_1_chess_display_0_0/design_1_chess_display_0_0_sim_netlist.v
// Design      : design_1_chess_display_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_chess_display_0_0,chess_display,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "module_ref" *) 
(* X_CORE_INFO = "chess_display,Vivado 2018.2" *) 
(* NotValidForBitStream *)
module design_1_chess_display_0_0
   (clk,
    square_data,
    square_addr,
    vgaRed,
    vgaGreen,
    vgaBlue,
    Hsync,
    Vsync);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1" *) input clk;
  input [31:0]square_data;
  output [31:0]square_addr;
  output [3:0]vgaRed;
  output [3:0]vgaGreen;
  output [3:0]vgaBlue;
  output Hsync;
  output Vsync;

  wire \<const0> ;
  wire Hsync;
  wire Vsync;
  wire clk;
  wire [7:2]\^square_addr ;
  wire [31:0]square_data;
  wire [3:0]\^vgaBlue ;
  wire [3:1]\^vgaGreen ;
  wire [3:0]\^vgaRed ;

  assign square_addr[31] = \<const0> ;
  assign square_addr[30] = \<const0> ;
  assign square_addr[29] = \<const0> ;
  assign square_addr[28] = \<const0> ;
  assign square_addr[27] = \<const0> ;
  assign square_addr[26] = \<const0> ;
  assign square_addr[25] = \<const0> ;
  assign square_addr[24] = \<const0> ;
  assign square_addr[23] = \<const0> ;
  assign square_addr[22] = \<const0> ;
  assign square_addr[21] = \<const0> ;
  assign square_addr[20] = \<const0> ;
  assign square_addr[19] = \<const0> ;
  assign square_addr[18] = \<const0> ;
  assign square_addr[17] = \<const0> ;
  assign square_addr[16] = \<const0> ;
  assign square_addr[15] = \<const0> ;
  assign square_addr[14] = \<const0> ;
  assign square_addr[13] = \<const0> ;
  assign square_addr[12] = \<const0> ;
  assign square_addr[11] = \<const0> ;
  assign square_addr[10] = \<const0> ;
  assign square_addr[9] = \<const0> ;
  assign square_addr[8] = \<const0> ;
  assign square_addr[7:2] = \^square_addr [7:2];
  assign square_addr[1] = \<const0> ;
  assign square_addr[0] = \<const0> ;
  assign vgaBlue[3:2] = \^vgaBlue [3:2];
  assign vgaBlue[1] = \^vgaBlue [0];
  assign vgaBlue[0] = \^vgaBlue [0];
  assign vgaGreen[3:1] = \^vgaGreen [3:1];
  assign vgaGreen[0] = \^vgaRed [0];
  assign vgaRed[3] = \^vgaRed [3];
  assign vgaRed[2] = \^vgaGreen [3];
  assign vgaRed[1] = \^vgaRed [0];
  assign vgaRed[0] = \^vgaRed [0];
  GND GND
       (.G(\<const0> ));
  design_1_chess_display_0_0_chess_display inst
       (.Hsync(Hsync),
        .Vsync(Vsync),
        .clk(clk),
        .square_addr(\^square_addr ),
        .square_data(square_data[6:0]),
        .vgaBlue({\^vgaBlue [3:2],\^vgaBlue [0]}),
        .vgaGreen(\^vgaGreen [2:1]),
        .vgaRed({\^vgaRed [3],\^vgaGreen [3],\^vgaRed [0]}));
endmodule

(* ORIG_REF_NAME = "chess_display" *) 
module design_1_chess_display_0_0_chess_display
   (square_addr,
    vgaRed,
    vgaGreen,
    vgaBlue,
    Hsync,
    Vsync,
    clk,
    square_data);
  output [5:0]square_addr;
  output [2:0]vgaRed;
  output [1:0]vgaGreen;
  output [2:0]vgaBlue;
  output Hsync;
  output Vsync;
  input clk;
  input [6:0]square_data;

  wire Hsync;
  wire Vsync;
  wire clk;
  wire \col[0]_i_1_n_0 ;
  wire \col[1]_i_1_n_0 ;
  wire \col[2]_i_1_n_0 ;
  wire \col[2]_i_3_n_0 ;
  wire [11:1]color;
  wire hsync;
  wire pixel_tick;
  wire [2:0]row;
  wire \row[0]_i_1_n_0 ;
  wire \row[1]_i_1_n_0 ;
  wire \row[2]_i_1_n_0 ;
  wire [6:1]shape_row__98;
  wire [3:2]shape_y0;
  wire [5:0]square_addr;
  wire [6:0]square_data;
  wire [5:0]square_x;
  wire \square_x_reg_n_0_[0] ;
  wire \square_x_reg_n_0_[1] ;
  wire \square_x_reg_n_0_[2] ;
  wire \square_x_reg_n_0_[3] ;
  wire \square_x_reg_n_0_[4] ;
  wire \square_x_reg_n_0_[5] ;
  wire [5:0]square_y;
  wire \square_y_reg_n_0_[0] ;
  wire \square_y_reg_n_0_[1] ;
  wire \square_y_reg_n_0_[2] ;
  wire \square_y_reg_n_0_[3] ;
  wire \square_y_reg_n_0_[4] ;
  wire \square_y_reg_n_0_[5] ;
  wire [2:0]vgaBlue;
  wire [1:0]vgaGreen;
  wire \vgaGreen[2]_i_2_n_0 ;
  wire [2:0]vgaRed;
  wire \vgaRed[2]_i_2_n_0 ;
  wire \vgaRed[2]_i_3_n_0 ;
  wire \vgaRed[3]_i_10_n_0 ;
  wire \vgaRed[3]_i_12_n_0 ;
  wire \vgaRed[3]_i_13_n_0 ;
  wire \vgaRed[3]_i_15_n_0 ;
  wire \vgaRed[3]_i_18_n_0 ;
  wire \vgaRed[3]_i_19_n_0 ;
  wire \vgaRed[3]_i_20_n_0 ;
  wire \vgaRed[3]_i_22_n_0 ;
  wire \vgaRed[3]_i_26_n_0 ;
  wire \vgaRed[3]_i_27_n_0 ;
  wire \vgaRed[3]_i_28_n_0 ;
  wire \vgaRed[3]_i_29_n_0 ;
  wire \vgaRed[3]_i_3_n_0 ;
  wire \vgaRed[3]_i_6_n_0 ;
  wire \vgaRed[3]_i_7_n_0 ;
  wire \vgaRed[3]_i_8_n_0 ;
  wire \vgaRed[3]_i_9_n_0 ;
  wire vga_n_1;
  wire vga_n_14;
  wire vga_n_2;
  wire vga_n_3;
  wire vga_n_4;
  wire vsync;

  FDRE #(
    .INIT(1'b1)) 
    Hsync_reg
       (.C(clk),
        .CE(pixel_tick),
        .D(hsync),
        .Q(Hsync),
        .R(1'b0));
  FDRE #(
    .INIT(1'b1)) 
    Vsync_reg
       (.C(clk),
        .CE(pixel_tick),
        .D(vsync),
        .Q(Vsync),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \col[0]_i_1 
       (.I0(square_addr[0]),
        .I1(vga_n_14),
        .I2(vga_n_3),
        .O(\col[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \col[1]_i_1 
       (.I0(square_addr[1]),
        .I1(vga_n_14),
        .I2(square_addr[0]),
        .I3(vga_n_3),
        .O(\col[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \col[2]_i_1 
       (.I0(square_addr[2]),
        .I1(vga_n_14),
        .I2(square_addr[1]),
        .I3(square_addr[0]),
        .I4(vga_n_3),
        .O(\col[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \col[2]_i_3 
       (.I0(\square_x_reg_n_0_[1] ),
        .I1(\square_x_reg_n_0_[0] ),
        .O(\col[2]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \col_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\col[0]_i_1_n_0 ),
        .Q(square_addr[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \col_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\col[1]_i_1_n_0 ),
        .Q(square_addr[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \col_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\col[2]_i_1_n_0 ),
        .Q(square_addr[2]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \row[0]_i_1 
       (.I0(row[0]),
        .I1(vga_n_1),
        .I2(vga_n_2),
        .O(\row[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \row[1]_i_1 
       (.I0(row[1]),
        .I1(vga_n_1),
        .I2(row[0]),
        .I3(vga_n_2),
        .O(\row[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \row[2]_i_1 
       (.I0(row[2]),
        .I1(vga_n_1),
        .I2(row[1]),
        .I3(row[0]),
        .I4(vga_n_2),
        .O(\row[2]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \row_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\row[0]_i_1_n_0 ),
        .Q(row[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \row_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\row[1]_i_1_n_0 ),
        .Q(row[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \row_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\row[2]_i_1_n_0 ),
        .Q(row[2]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \square_addr[5]_INST_0 
       (.I0(row[0]),
        .O(square_addr[3]));
  LUT1 #(
    .INIT(2'h1)) 
    \square_addr[6]_INST_0 
       (.I0(row[1]),
        .O(square_addr[4]));
  LUT1 #(
    .INIT(2'h1)) 
    \square_addr[7]_INST_0 
       (.I0(row[2]),
        .O(square_addr[5]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \square_x[0]_i_1 
       (.I0(\square_x_reg_n_0_[0] ),
        .O(square_x[0]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \square_x[1]_i_1 
       (.I0(\square_x_reg_n_0_[1] ),
        .I1(\square_x_reg_n_0_[0] ),
        .O(square_x[1]));
  LUT6 #(
    .INIT(64'h1555AAAAAAAAAAAA)) 
    \square_x[2]_i_1 
       (.I0(\square_x_reg_n_0_[2] ),
        .I1(\square_x_reg_n_0_[4] ),
        .I2(\square_x_reg_n_0_[5] ),
        .I3(\square_x_reg_n_0_[3] ),
        .I4(\square_x_reg_n_0_[1] ),
        .I5(\square_x_reg_n_0_[0] ),
        .O(square_x[2]));
  LUT6 #(
    .INIT(64'h15AAFF00FF00FF00)) 
    \square_x[3]_i_1 
       (.I0(\square_x_reg_n_0_[2] ),
        .I1(\square_x_reg_n_0_[4] ),
        .I2(\square_x_reg_n_0_[5] ),
        .I3(\square_x_reg_n_0_[3] ),
        .I4(\square_x_reg_n_0_[1] ),
        .I5(\square_x_reg_n_0_[0] ),
        .O(square_x[3]));
  LUT6 #(
    .INIT(64'h7F7F7FFF80008000)) 
    \square_x[4]_i_1 
       (.I0(\square_x_reg_n_0_[3] ),
        .I1(\square_x_reg_n_0_[1] ),
        .I2(\square_x_reg_n_0_[0] ),
        .I3(\square_x_reg_n_0_[2] ),
        .I4(\square_x_reg_n_0_[5] ),
        .I5(\square_x_reg_n_0_[4] ),
        .O(square_x[4]));
  LUT6 #(
    .INIT(64'h5FFFFFFF80000000)) 
    \square_x[5]_i_2 
       (.I0(\square_x_reg_n_0_[4] ),
        .I1(\square_x_reg_n_0_[2] ),
        .I2(\square_x_reg_n_0_[0] ),
        .I3(\square_x_reg_n_0_[1] ),
        .I4(\square_x_reg_n_0_[3] ),
        .I5(\square_x_reg_n_0_[5] ),
        .O(square_x[5]));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[0] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[0]),
        .Q(\square_x_reg_n_0_[0] ),
        .R(vga_n_3));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[1] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[1]),
        .Q(\square_x_reg_n_0_[1] ),
        .R(vga_n_3));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[2] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[2]),
        .Q(\square_x_reg_n_0_[2] ),
        .R(vga_n_3));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[3] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[3]),
        .Q(\square_x_reg_n_0_[3] ),
        .R(vga_n_3));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[4] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[4]),
        .Q(\square_x_reg_n_0_[4] ),
        .R(vga_n_3));
  FDRE #(
    .INIT(1'b0)) 
    \square_x_reg[5] 
       (.C(clk),
        .CE(pixel_tick),
        .D(square_x[5]),
        .Q(\square_x_reg_n_0_[5] ),
        .R(vga_n_3));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \square_y[0]_i_1 
       (.I0(\square_y_reg_n_0_[0] ),
        .O(square_y[0]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \square_y[1]_i_1 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[0] ),
        .O(square_y[1]));
  LUT6 #(
    .INIT(64'h5555FFFF2AAA0000)) 
    \square_y[2]_i_1 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[3] ),
        .I2(\square_y_reg_n_0_[4] ),
        .I3(\square_y_reg_n_0_[5] ),
        .I4(\square_y_reg_n_0_[0] ),
        .I5(\square_y_reg_n_0_[2] ),
        .O(square_y[2]));
  LUT6 #(
    .INIT(64'h6666CCCC4CCCCCCC)) 
    \square_y[3]_i_1 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[3] ),
        .I2(\square_y_reg_n_0_[4] ),
        .I3(\square_y_reg_n_0_[5] ),
        .I4(\square_y_reg_n_0_[0] ),
        .I5(\square_y_reg_n_0_[2] ),
        .O(square_y[3]));
  LUT6 #(
    .INIT(64'h7878F0F070F0F0F0)) 
    \square_y[4]_i_1 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[3] ),
        .I2(\square_y_reg_n_0_[4] ),
        .I3(\square_y_reg_n_0_[5] ),
        .I4(\square_y_reg_n_0_[0] ),
        .I5(\square_y_reg_n_0_[2] ),
        .O(square_y[4]));
  LUT6 #(
    .INIT(64'h5FFFFFFF80000000)) 
    \square_y[5]_i_2 
       (.I0(\square_y_reg_n_0_[4] ),
        .I1(\square_y_reg_n_0_[2] ),
        .I2(\square_y_reg_n_0_[0] ),
        .I3(\square_y_reg_n_0_[1] ),
        .I4(\square_y_reg_n_0_[3] ),
        .I5(\square_y_reg_n_0_[5] ),
        .O(square_y[5]));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[0] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[0]),
        .Q(\square_y_reg_n_0_[0] ),
        .R(vga_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[1] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[1]),
        .Q(\square_y_reg_n_0_[1] ),
        .R(vga_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[2] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[2]),
        .Q(\square_y_reg_n_0_[2] ),
        .R(vga_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[3] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[3]),
        .Q(\square_y_reg_n_0_[3] ),
        .R(vga_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[4] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[4]),
        .Q(\square_y_reg_n_0_[4] ),
        .R(vga_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \square_y_reg[5] 
       (.C(clk),
        .CE(vga_n_4),
        .D(square_y[5]),
        .Q(\square_y_reg_n_0_[5] ),
        .R(vga_n_2));
  design_1_chess_display_0_0_vga_controller vga
       (.E(vga_n_4),
        .Q({\square_y_reg_n_0_[5] ,\square_y_reg_n_0_[4] ,\square_y_reg_n_0_[3] ,\square_y_reg_n_0_[2] ,\square_y_reg_n_0_[1] ,\square_y_reg_n_0_[0] }),
        .clk(clk),
        .\col_reg[0] (vga_n_14),
        .\col_reg[0]_0 (\vgaRed[2]_i_2_n_0 ),
        .color({color[11:9],color[6:5],color[3:1]}),
        .hsync(hsync),
        .pixel_tick(pixel_tick),
        .\row_reg[0] (vga_n_1),
        .\row_reg[0]_0 (\vgaGreen[2]_i_2_n_0 ),
        .square_data(square_data[6:3]),
        .\square_data[6] (\vgaRed[2]_i_3_n_0 ),
        .\square_x_reg[1] (\col[2]_i_3_n_0 ),
        .\square_x_reg[5] (vga_n_3),
        .\square_x_reg[5]_0 ({\square_x_reg_n_0_[5] ,\square_x_reg_n_0_[4] ,\square_x_reg_n_0_[3] ,\square_x_reg_n_0_[2] }),
        .\square_y_reg[0] (vga_n_2),
        .\square_y_reg[5] (\vgaRed[3]_i_3_n_0 ),
        .vsync(vsync));
  FDRE #(
    .INIT(1'b0)) 
    \vgaBlue_reg[1] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[1]),
        .Q(vgaBlue[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vgaBlue_reg[2] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[2]),
        .Q(vgaBlue[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vgaBlue_reg[3] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[3]),
        .Q(vgaBlue[2]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hBE)) 
    \vgaGreen[2]_i_2 
       (.I0(square_data[6]),
        .I1(row[0]),
        .I2(square_addr[0]),
        .O(\vgaGreen[2]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vgaGreen_reg[1] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[5]),
        .Q(vgaGreen[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vgaGreen_reg[2] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[6]),
        .Q(vgaGreen[1]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h9)) 
    \vgaRed[2]_i_2 
       (.I0(square_addr[0]),
        .I1(row[0]),
        .O(\vgaRed[2]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \vgaRed[2]_i_3 
       (.I0(square_data[4]),
        .I1(square_data[6]),
        .O(\vgaRed[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFEAEFAFAFEAEFAAA)) 
    \vgaRed[3]_i_10 
       (.I0(\vgaRed[3]_i_20_n_0 ),
        .I1(shape_row__98[1]),
        .I2(\vgaRed[3]_i_19_n_0 ),
        .I3(\vgaRed[3]_i_22_n_0 ),
        .I4(\vgaRed[3]_i_18_n_0 ),
        .I5(shape_row__98[2]),
        .O(\vgaRed[3]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h7FFF7F80)) 
    \vgaRed[3]_i_12 
       (.I0(\square_x_reg_n_0_[3] ),
        .I1(\square_x_reg_n_0_[2] ),
        .I2(\square_x_reg_n_0_[1] ),
        .I3(\square_x_reg_n_0_[5] ),
        .I4(\square_x_reg_n_0_[4] ),
        .O(\vgaRed[3]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \vgaRed[3]_i_13 
       (.I0(\square_y_reg_n_0_[3] ),
        .I1(\square_y_reg_n_0_[1] ),
        .I2(\square_y_reg_n_0_[2] ),
        .O(\vgaRed[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h10219AA2AAA00088)) 
    \vgaRed[3]_i_14 
       (.I0(shape_y0[3]),
        .I1(square_data[0]),
        .I2(shape_y0[2]),
        .I3(\vgaRed[3]_i_26_n_0 ),
        .I4(square_data[1]),
        .I5(square_data[2]),
        .O(shape_row__98[6]));
  LUT6 #(
    .INIT(64'h2800000000000000)) 
    \vgaRed[3]_i_15 
       (.I0(\vgaRed[3]_i_19_n_0 ),
        .I1(square_data[1]),
        .I2(square_data[2]),
        .I3(\vgaRed[3]_i_18_n_0 ),
        .I4(\vgaRed[3]_i_26_n_0 ),
        .I5(\vgaRed[3]_i_27_n_0 ),
        .O(\vgaRed[3]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h1555FEFFFFFEA8AA)) 
    \vgaRed[3]_i_16 
       (.I0(square_data[2]),
        .I1(shape_y0[3]),
        .I2(shape_y0[2]),
        .I3(\vgaRed[3]_i_26_n_0 ),
        .I4(square_data[1]),
        .I5(square_data[0]),
        .O(shape_row__98[4]));
  LUT6 #(
    .INIT(64'h00EBA3BAF3EEBB00)) 
    \vgaRed[3]_i_17 
       (.I0(shape_y0[3]),
        .I1(\vgaRed[3]_i_26_n_0 ),
        .I2(shape_y0[2]),
        .I3(square_data[2]),
        .I4(square_data[1]),
        .I5(square_data[0]),
        .O(shape_row__98[5]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \vgaRed[3]_i_18 
       (.I0(\square_x_reg_n_0_[2] ),
        .I1(\square_x_reg_n_0_[1] ),
        .O(\vgaRed[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h87)) 
    \vgaRed[3]_i_19 
       (.I0(\square_x_reg_n_0_[2] ),
        .I1(\square_x_reg_n_0_[1] ),
        .I2(\square_x_reg_n_0_[3] ),
        .O(\vgaRed[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h00000060)) 
    \vgaRed[3]_i_20 
       (.I0(\square_x_reg_n_0_[2] ),
        .I1(\square_x_reg_n_0_[1] ),
        .I2(\square_x_reg_n_0_[3] ),
        .I3(square_data[1]),
        .I4(\vgaRed[3]_i_28_n_0 ),
        .O(\vgaRed[3]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h50B03CA240905282)) 
    \vgaRed[3]_i_21 
       (.I0(square_data[1]),
        .I1(\vgaRed[3]_i_26_n_0 ),
        .I2(shape_y0[3]),
        .I3(square_data[2]),
        .I4(square_data[0]),
        .I5(shape_y0[2]),
        .O(shape_row__98[1]));
  LUT6 #(
    .INIT(64'h2222A8AA28AA8088)) 
    \vgaRed[3]_i_22 
       (.I0(\vgaRed[3]_i_18_n_0 ),
        .I1(square_data[1]),
        .I2(shape_y0[3]),
        .I3(\vgaRed[3]_i_29_n_0 ),
        .I4(square_data[0]),
        .I5(square_data[2]),
        .O(\vgaRed[3]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h77EE376E21AE060E)) 
    \vgaRed[3]_i_23 
       (.I0(square_data[1]),
        .I1(square_data[2]),
        .I2(\vgaRed[3]_i_26_n_0 ),
        .I3(square_data[0]),
        .I4(shape_y0[2]),
        .I5(shape_y0[3]),
        .O(shape_row__98[2]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \vgaRed[3]_i_24 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[2] ),
        .I2(\square_y_reg_n_0_[3] ),
        .O(shape_y0[3]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \vgaRed[3]_i_25 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[2] ),
        .O(shape_y0[2]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \vgaRed[3]_i_26 
       (.I0(\square_y_reg_n_0_[2] ),
        .I1(\square_y_reg_n_0_[1] ),
        .I2(\square_y_reg_n_0_[3] ),
        .I3(\square_y_reg_n_0_[4] ),
        .O(\vgaRed[3]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h001E6000)) 
    \vgaRed[3]_i_27 
       (.I0(\square_y_reg_n_0_[1] ),
        .I1(\square_y_reg_n_0_[2] ),
        .I2(\square_y_reg_n_0_[3] ),
        .I3(square_data[1]),
        .I4(square_data[0]),
        .O(\vgaRed[3]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hFFF7777FFFFFFFFF)) 
    \vgaRed[3]_i_28 
       (.I0(square_data[0]),
        .I1(square_data[2]),
        .I2(\square_y_reg_n_0_[2] ),
        .I3(\square_y_reg_n_0_[1] ),
        .I4(\square_y_reg_n_0_[3] ),
        .I5(\square_y_reg_n_0_[4] ),
        .O(\vgaRed[3]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h600A)) 
    \vgaRed[3]_i_29 
       (.I0(\square_y_reg_n_0_[4] ),
        .I1(\square_y_reg_n_0_[3] ),
        .I2(\square_y_reg_n_0_[2] ),
        .I3(\square_y_reg_n_0_[1] ),
        .O(\vgaRed[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hA2A2A20080808000)) 
    \vgaRed[3]_i_3 
       (.I0(\vgaRed[3]_i_6_n_0 ),
        .I1(\vgaRed[3]_i_7_n_0 ),
        .I2(\vgaRed[3]_i_8_n_0 ),
        .I3(square_data[0]),
        .I4(\vgaRed[3]_i_9_n_0 ),
        .I5(\vgaRed[3]_i_10_n_0 ),
        .O(\vgaRed[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000A0A0A00828282)) 
    \vgaRed[3]_i_6 
       (.I0(\vgaRed[3]_i_12_n_0 ),
        .I1(\vgaRed[3]_i_13_n_0 ),
        .I2(\square_y_reg_n_0_[5] ),
        .I3(\square_x_reg_n_0_[5] ),
        .I4(\square_x_reg_n_0_[4] ),
        .I5(\square_y_reg_n_0_[4] ),
        .O(\vgaRed[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \vgaRed[3]_i_7 
       (.I0(\square_x_reg_n_0_[1] ),
        .I1(\square_x_reg_n_0_[2] ),
        .I2(\square_x_reg_n_0_[3] ),
        .I3(\square_x_reg_n_0_[4] ),
        .O(\vgaRed[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hCCCCEEEEFFCCFCFC)) 
    \vgaRed[3]_i_8 
       (.I0(shape_row__98[6]),
        .I1(\vgaRed[3]_i_15_n_0 ),
        .I2(shape_row__98[4]),
        .I3(shape_row__98[5]),
        .I4(\vgaRed[3]_i_18_n_0 ),
        .I5(\vgaRed[3]_i_19_n_0 ),
        .O(\vgaRed[3]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \vgaRed[3]_i_9 
       (.I0(square_data[1]),
        .I1(square_data[2]),
        .O(\vgaRed[3]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vgaRed_reg[1] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[9]),
        .Q(vgaRed[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vgaRed_reg[2] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[10]),
        .Q(vgaRed[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \vgaRed_reg[3] 
       (.C(clk),
        .CE(pixel_tick),
        .D(color[11]),
        .Q(vgaRed[2]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "vga_controller" *) 
module design_1_chess_display_0_0_vga_controller
   (pixel_tick,
    \row_reg[0] ,
    \square_y_reg[0] ,
    \square_x_reg[5] ,
    E,
    hsync,
    color,
    \col_reg[0] ,
    vsync,
    clk,
    Q,
    square_data,
    \square_y_reg[5] ,
    \col_reg[0]_0 ,
    \square_data[6] ,
    \row_reg[0]_0 ,
    \square_x_reg[1] ,
    \square_x_reg[5]_0 );
  output pixel_tick;
  output \row_reg[0] ;
  output \square_y_reg[0] ;
  output \square_x_reg[5] ;
  output [0:0]E;
  output hsync;
  output [7:0]color;
  output \col_reg[0] ;
  output vsync;
  input clk;
  input [5:0]Q;
  input [3:0]square_data;
  input \square_y_reg[5] ;
  input \col_reg[0]_0 ;
  input \square_data[6] ;
  input \row_reg[0]_0 ;
  input \square_x_reg[1] ;
  input [3:0]\square_x_reg[5]_0 ;

  wire [0:0]E;
  wire [5:0]Q;
  wire Vsync_i_2_n_0;
  wire clk;
  wire [1:0]cnt;
  wire \cnt[0]_i_1_n_0 ;
  wire \cnt[1]_i_1_n_0 ;
  wire \col_reg[0] ;
  wire \col_reg[0]_0 ;
  wire [7:0]color;
  wire [9:3]data0;
  wire hsync;
  wire on_board;
  wire on_board0;
  wire pixel_tick;
  wire pixel_tick_i_1_n_0;
  wire \row[2]_i_3_n_0 ;
  wire \row[2]_i_4_n_0 ;
  wire \row_reg[0] ;
  wire \row_reg[0]_0 ;
  wire [3:0]square_data;
  wire \square_data[6] ;
  wire \square_x[5]_i_3_n_0 ;
  wire \square_x_reg[1] ;
  wire \square_x_reg[5] ;
  wire [3:0]\square_x_reg[5]_0 ;
  wire \square_y[5]_i_3_n_0 ;
  wire \square_y[5]_i_4_n_0 ;
  wire \square_y[5]_i_5_n_0 ;
  wire \square_y_reg[0] ;
  wire \square_y_reg[5] ;
  wire \vgaRed[3]_i_4_n_0 ;
  wire \vgaRed[3]_i_5_n_0 ;
  wire vsync;
  wire [9:0]x;
  wire \x[2]_i_2_n_0 ;
  wire \x[6]_i_3_n_0 ;
  wire \x[9]_i_2_n_0 ;
  wire \x[9]_i_3_n_0 ;
  wire \x[9]_i_5_n_0 ;
  wire [9:0]x_0;
  wire [9:0]y;
  wire \y[2]_i_2_n_0 ;
  wire \y[3]_i_2_n_0 ;
  wire \y[4]_i_2_n_0 ;
  wire \y[5]_i_2_n_0 ;
  wire \y[6]_i_2_n_0 ;
  wire \y[7]_i_2_n_0 ;
  wire \y[8]_i_2_n_0 ;
  wire \y[9]_i_3_n_0 ;
  wire \y[9]_i_4_n_0 ;
  wire \y[9]_i_5_n_0 ;
  wire \y[9]_i_6_n_0 ;
  wire \y[9]_i_7_n_0 ;
  wire \y[9]_i_8_n_0 ;
  wire [9:0]y_1;

  LUT6 #(
    .INIT(64'hFF81FFFFFFFFFFFF)) 
    Hsync_i_1
       (.I0(x[6]),
        .I1(x[5]),
        .I2(x[4]),
        .I3(x[8]),
        .I4(x[7]),
        .I5(x[9]),
        .O(hsync));
  LUT6 #(
    .INIT(64'hFFFFFFDFFFFFFFFF)) 
    Vsync_i_1
       (.I0(y[3]),
        .I1(y[9]),
        .I2(Vsync_i_2_n_0),
        .I3(y[4]),
        .I4(y[2]),
        .I5(y[1]),
        .O(vsync));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    Vsync_i_2
       (.I0(y[6]),
        .I1(y[5]),
        .I2(y[8]),
        .I3(y[7]),
        .O(Vsync_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1 
       (.I0(cnt[0]),
        .O(\cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1 
       (.I0(cnt[1]),
        .I1(cnt[0]),
        .O(\cnt[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\cnt[0]_i_1_n_0 ),
        .Q(cnt[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\cnt[1]_i_1_n_0 ),
        .Q(cnt[1]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    \col[2]_i_2 
       (.I0(\square_x_reg[1] ),
        .I1(\square_x_reg[5]_0 [3]),
        .I2(pixel_tick),
        .I3(\square_x_reg[5]_0 [0]),
        .I4(\square_x_reg[5]_0 [1]),
        .I5(\square_x_reg[5]_0 [2]),
        .O(\col_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    pixel_tick_i_1
       (.I0(cnt[0]),
        .I1(cnt[1]),
        .O(pixel_tick_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pixel_tick_reg
       (.C(clk),
        .CE(1'b1),
        .D(pixel_tick_i_1_n_0),
        .Q(pixel_tick),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \row[2]_i_2 
       (.I0(\row[2]_i_3_n_0 ),
        .I1(Q[0]),
        .I2(Q[4]),
        .I3(Q[2]),
        .I4(\row[2]_i_4_n_0 ),
        .I5(\y[9]_i_4_n_0 ),
        .O(\row_reg[0] ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \row[2]_i_3 
       (.I0(x[9]),
        .I1(x[4]),
        .I2(Q[5]),
        .I3(x[8]),
        .I4(Q[3]),
        .I5(Q[1]),
        .O(\row[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \row[2]_i_4 
       (.I0(x[6]),
        .I1(x[5]),
        .I2(x[7]),
        .O(\row[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    \square_x[5]_i_1 
       (.I0(x[8]),
        .I1(x[9]),
        .I2(x[5]),
        .I3(x[4]),
        .I4(\square_x[5]_i_3_n_0 ),
        .I5(\y[9]_i_4_n_0 ),
        .O(\square_x_reg[5] ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \square_x[5]_i_3 
       (.I0(x[6]),
        .I1(x[7]),
        .O(\square_x[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000800000000)) 
    \square_y[5]_i_1 
       (.I0(\square_y[5]_i_3_n_0 ),
        .I1(\y[9]_i_4_n_0 ),
        .I2(x[6]),
        .I3(x[5]),
        .I4(x[7]),
        .I5(\square_y[5]_i_4_n_0 ),
        .O(\square_y_reg[0] ));
  LUT6 #(
    .INIT(64'h1000000000000000)) 
    \square_y[5]_i_3 
       (.I0(y[7]),
        .I1(y[8]),
        .I2(y[9]),
        .I3(x[8]),
        .I4(x[4]),
        .I5(x[9]),
        .O(\square_y[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000400)) 
    \square_y[5]_i_4 
       (.I0(y[0]),
        .I1(y[2]),
        .I2(y[1]),
        .I3(\square_y[5]_i_5_n_0 ),
        .I4(y[5]),
        .I5(y[6]),
        .O(\square_y[5]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \square_y[5]_i_5 
       (.I0(y[3]),
        .I1(y[4]),
        .O(\square_y[5]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \vgaBlue[1]_i_1 
       (.I0(square_data[0]),
        .I1(\square_y_reg[5] ),
        .I2(on_board),
        .O(color[0]));
  LUT6 #(
    .INIT(64'h220A220A2200220A)) 
    \vgaBlue[2]_i_1 
       (.I0(on_board),
        .I1(square_data[0]),
        .I2(square_data[2]),
        .I3(\square_y_reg[5] ),
        .I4(\col_reg[0]_0 ),
        .I5(\square_data[6] ),
        .O(color[1]));
  LUT6 #(
    .INIT(64'h02028A8A0002888A)) 
    \vgaBlue[3]_i_1 
       (.I0(on_board),
        .I1(\square_y_reg[5] ),
        .I2(square_data[2]),
        .I3(\row_reg[0]_0 ),
        .I4(square_data[0]),
        .I5(square_data[1]),
        .O(color[2]));
  LUT6 #(
    .INIT(64'h00AA0002AAAAAA02)) 
    \vgaGreen[1]_i_1 
       (.I0(on_board),
        .I1(square_data[3]),
        .I2(square_data[1]),
        .I3(\square_y_reg[5] ),
        .I4(square_data[2]),
        .I5(square_data[0]),
        .O(color[3]));
  LUT6 #(
    .INIT(64'h2222AAAA222200A0)) 
    \vgaGreen[2]_i_1 
       (.I0(on_board),
        .I1(square_data[0]),
        .I2(\row_reg[0]_0 ),
        .I3(square_data[1]),
        .I4(\square_y_reg[5] ),
        .I5(square_data[2]),
        .O(color[4]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h44CC44C0)) 
    \vgaRed[1]_i_1 
       (.I0(square_data[0]),
        .I1(on_board),
        .I2(square_data[1]),
        .I3(\square_y_reg[5] ),
        .I4(square_data[2]),
        .O(color[5]));
  LUT6 #(
    .INIT(64'h4C4C4C4C4C4C4C40)) 
    \vgaRed[2]_i_1 
       (.I0(square_data[0]),
        .I1(on_board),
        .I2(\square_y_reg[5] ),
        .I3(square_data[2]),
        .I4(\col_reg[0]_0 ),
        .I5(\square_data[6] ),
        .O(color[6]));
  LUT6 #(
    .INIT(64'h4C4C4C404C4C4C4C)) 
    \vgaRed[3]_i_1 
       (.I0(square_data[0]),
        .I1(on_board),
        .I2(\square_y_reg[5] ),
        .I3(square_data[2]),
        .I4(square_data[1]),
        .I5(square_data[3]),
        .O(color[7]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h15555555)) 
    \vgaRed[3]_i_11 
       (.I0(y[9]),
        .I1(y[7]),
        .I2(y[8]),
        .I3(y[5]),
        .I4(y[6]),
        .O(on_board0));
  LUT6 #(
    .INIT(64'h0088008800880880)) 
    \vgaRed[3]_i_2 
       (.I0(\vgaRed[3]_i_4_n_0 ),
        .I1(\vgaRed[3]_i_5_n_0 ),
        .I2(x[8]),
        .I3(x[9]),
        .I4(x[7]),
        .I5(x[6]),
        .O(on_board));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h2AAA)) 
    \vgaRed[3]_i_4 
       (.I0(on_board0),
        .I1(x[5]),
        .I2(x[9]),
        .I3(x[4]),
        .O(\vgaRed[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \vgaRed[3]_i_5 
       (.I0(x[7]),
        .I1(x[9]),
        .I2(x[8]),
        .I3(x[5]),
        .I4(x[4]),
        .O(\vgaRed[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFDF)) 
    \x[0]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(x[0]),
        .O(x_0[0]));
  LUT5 #(
    .INIT(32'h00FEFE00)) 
    \x[1]_i_1 
       (.I0(\x[2]_i_2_n_0 ),
        .I1(\x[9]_i_2_n_0 ),
        .I2(\x[9]_i_3_n_0 ),
        .I3(x[1]),
        .I4(x[0]),
        .O(x_0[1]));
  LUT6 #(
    .INIT(64'h00FEFE00FE00FE00)) 
    \x[2]_i_1 
       (.I0(\x[2]_i_2_n_0 ),
        .I1(\x[9]_i_2_n_0 ),
        .I2(\x[9]_i_3_n_0 ),
        .I3(x[2]),
        .I4(x[1]),
        .I5(x[0]),
        .O(x_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \x[2]_i_2 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .O(\x[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[3]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[3]),
        .O(x_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \x[3]_i_2 
       (.I0(x[1]),
        .I1(x[0]),
        .I2(x[2]),
        .I3(x[3]),
        .O(data0[3]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[4]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[4]),
        .O(x_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \x[4]_i_2 
       (.I0(x[2]),
        .I1(x[0]),
        .I2(x[1]),
        .I3(x[3]),
        .I4(x[4]),
        .O(data0[4]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[5]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[5]),
        .O(x_0[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \x[5]_i_2 
       (.I0(x[3]),
        .I1(x[1]),
        .I2(x[0]),
        .I3(x[2]),
        .I4(x[4]),
        .I5(x[5]),
        .O(data0[5]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[6]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[6]),
        .O(x_0[6]));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \x[6]_i_2 
       (.I0(x[4]),
        .I1(x[2]),
        .I2(\x[6]_i_3_n_0 ),
        .I3(x[3]),
        .I4(x[5]),
        .I5(x[6]),
        .O(data0[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \x[6]_i_3 
       (.I0(x[1]),
        .I1(x[0]),
        .O(\x[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[7]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[7]),
        .O(x_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \x[7]_i_2 
       (.I0(\x[9]_i_5_n_0 ),
        .I1(x[6]),
        .I2(x[7]),
        .O(data0[7]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[8]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[8]),
        .O(x_0[8]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \x[8]_i_2 
       (.I0(x[6]),
        .I1(\x[9]_i_5_n_0 ),
        .I2(x[7]),
        .I3(x[8]),
        .O(data0[8]));
  LUT6 #(
    .INIT(64'hFFFFFFDF00000000)) 
    \x[9]_i_1 
       (.I0(x[8]),
        .I1(x[7]),
        .I2(x[9]),
        .I3(\x[9]_i_2_n_0 ),
        .I4(\x[9]_i_3_n_0 ),
        .I5(data0[9]),
        .O(x_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFF5DFF)) 
    \x[9]_i_2 
       (.I0(x[8]),
        .I1(x[6]),
        .I2(x[7]),
        .I3(x[4]),
        .I4(x[5]),
        .O(\x[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7F7F7FFF7FFF7FFF)) 
    \x[9]_i_3 
       (.I0(x[0]),
        .I1(x[1]),
        .I2(x[2]),
        .I3(x[5]),
        .I4(x[3]),
        .I5(x[4]),
        .O(\x[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \x[9]_i_4 
       (.I0(x[7]),
        .I1(\x[9]_i_5_n_0 ),
        .I2(x[6]),
        .I3(x[8]),
        .I4(x[9]),
        .O(data0[9]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \x[9]_i_5 
       (.I0(x[5]),
        .I1(x[3]),
        .I2(x[1]),
        .I3(x[0]),
        .I4(x[2]),
        .I5(x[4]),
        .O(\x[9]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[0] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[0]),
        .Q(x[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[1] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[1]),
        .Q(x[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[2] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[2]),
        .Q(x[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[3] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[3]),
        .Q(x[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[4] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[4]),
        .Q(x[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[5] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[5]),
        .Q(x[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[6] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[6]),
        .Q(x[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[7] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[7]),
        .Q(x[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[8] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[8]),
        .Q(x[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \x_reg[9] 
       (.C(clk),
        .CE(pixel_tick),
        .D(x_0[9]),
        .Q(x[9]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h00000000FFFFFFEF)) 
    \y[0]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(y[0]),
        .O(y_1[0]));
  LUT5 #(
    .INIT(32'h00FEFE00)) 
    \y[1]_i_1 
       (.I0(\y[2]_i_2_n_0 ),
        .I1(\y[9]_i_5_n_0 ),
        .I2(\y[9]_i_6_n_0 ),
        .I3(y[1]),
        .I4(y[0]),
        .O(y_1[1]));
  LUT6 #(
    .INIT(64'h00FEFE00FE00FE00)) 
    \y[2]_i_1 
       (.I0(\y[2]_i_2_n_0 ),
        .I1(\y[9]_i_5_n_0 ),
        .I2(\y[9]_i_6_n_0 ),
        .I3(y[2]),
        .I4(y[1]),
        .I5(y[0]),
        .O(y_1[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \y[2]_i_2 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .O(\y[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[3]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[3]_i_2_n_0 ),
        .O(y_1[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \y[3]_i_2 
       (.I0(y[1]),
        .I1(y[0]),
        .I2(y[2]),
        .I3(y[3]),
        .O(\y[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[4]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[4]_i_2_n_0 ),
        .O(y_1[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \y[4]_i_2 
       (.I0(y[2]),
        .I1(y[0]),
        .I2(y[1]),
        .I3(y[3]),
        .I4(y[4]),
        .O(\y[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[5]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[5]_i_2_n_0 ),
        .O(y_1[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \y[5]_i_2 
       (.I0(y[3]),
        .I1(y[1]),
        .I2(y[0]),
        .I3(y[2]),
        .I4(y[4]),
        .I5(y[5]),
        .O(\y[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[6]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[6]_i_2_n_0 ),
        .O(y_1[6]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \y[6]_i_2 
       (.I0(\y[9]_i_8_n_0 ),
        .I1(y[6]),
        .O(\y[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[7]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[7]_i_2_n_0 ),
        .O(y_1[7]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \y[7]_i_2 
       (.I0(\y[9]_i_8_n_0 ),
        .I1(y[6]),
        .I2(y[7]),
        .O(\y[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[8]_i_1 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[8]_i_2_n_0 ),
        .O(y_1[8]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \y[8]_i_2 
       (.I0(y[6]),
        .I1(\y[9]_i_8_n_0 ),
        .I2(y[7]),
        .I3(y[8]),
        .O(\y[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000001000000000)) 
    \y[9]_i_1 
       (.I0(x[5]),
        .I1(x[6]),
        .I2(x[8]),
        .I3(x[7]),
        .I4(\y[9]_i_3_n_0 ),
        .I5(\y[9]_i_4_n_0 ),
        .O(E));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \y[9]_i_2 
       (.I0(y[8]),
        .I1(y[7]),
        .I2(y[9]),
        .I3(\y[9]_i_5_n_0 ),
        .I4(\y[9]_i_6_n_0 ),
        .I5(\y[9]_i_7_n_0 ),
        .O(y_1[9]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \y[9]_i_3 
       (.I0(x[9]),
        .I1(x[4]),
        .O(\y[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \y[9]_i_4 
       (.I0(pixel_tick),
        .I1(x[1]),
        .I2(x[0]),
        .I3(x[3]),
        .I4(x[2]),
        .O(\y[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFFFFFAE)) 
    \y[9]_i_5 
       (.I0(y[8]),
        .I1(y[6]),
        .I2(y[7]),
        .I3(y[5]),
        .I4(y[4]),
        .O(\y[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFDFFFDFFFDFDFDFF)) 
    \y[9]_i_6 
       (.I0(y[2]),
        .I1(y[1]),
        .I2(y[0]),
        .I3(y[5]),
        .I4(y[3]),
        .I5(y[4]),
        .O(\y[9]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \y[9]_i_7 
       (.I0(y[7]),
        .I1(\y[9]_i_8_n_0 ),
        .I2(y[6]),
        .I3(y[8]),
        .I4(y[9]),
        .O(\y[9]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \y[9]_i_8 
       (.I0(y[5]),
        .I1(y[3]),
        .I2(y[1]),
        .I3(y[0]),
        .I4(y[2]),
        .I5(y[4]),
        .O(\y[9]_i_8_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[0] 
       (.C(clk),
        .CE(E),
        .D(y_1[0]),
        .Q(y[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[1] 
       (.C(clk),
        .CE(E),
        .D(y_1[1]),
        .Q(y[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[2] 
       (.C(clk),
        .CE(E),
        .D(y_1[2]),
        .Q(y[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[3] 
       (.C(clk),
        .CE(E),
        .D(y_1[3]),
        .Q(y[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[4] 
       (.C(clk),
        .CE(E),
        .D(y_1[4]),
        .Q(y[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[5] 
       (.C(clk),
        .CE(E),
        .D(y_1[5]),
        .Q(y[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[6] 
       (.C(clk),
        .CE(E),
        .D(y_1[6]),
        .Q(y[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[7] 
       (.C(clk),
        .CE(E),
        .D(y_1[7]),
        .Q(y[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[8] 
       (.C(clk),
        .CE(E),
        .D(y_1[8]),
        .Q(y[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \y_reg[9] 
       (.C(clk),
        .CE(E),
        .D(y_1[9]),
        .Q(y[9]),
        .R(1'b0));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
