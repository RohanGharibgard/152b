-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Wed Dec  2 02:06:15 2026
-- Host        : Wind running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               C:/work/chess/Chess_Final_Project/Chess_Final_Project.srcs/sources_1/bd/design_1/ip/design_1_chess_display_0_0/design_1_chess_display_0_0_stub.vhdl
-- Design      : design_1_chess_display_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity design_1_chess_display_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    square_data : in STD_LOGIC_VECTOR ( 31 downto 0 );
    square_addr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    vgaRed : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vgaGreen : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vgaBlue : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Hsync : out STD_LOGIC;
    Vsync : out STD_LOGIC
  );

end design_1_chess_display_0_0;

architecture stub of design_1_chess_display_0_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "clk,square_data[31:0],square_addr[31:0],vgaRed[3:0],vgaGreen[3:0],vgaBlue[3:0],Hsync,Vsync";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "chess_display,Vivado 2018.2";
begin
end;
