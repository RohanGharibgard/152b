-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.2 (win64) Build 2258646 Thu Jun 14 20:03:12 MDT 2018
-- Date        : Wed Dec  2 02:06:15 2026
-- Host        : Wind running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               C:/work/chess/Chess_Final_Project/Chess_Final_Project.srcs/sources_1/bd/design_1/ip/design_1_chess_display_0_0/design_1_chess_display_0_0_sim_netlist.vhdl
-- Design      : design_1_chess_display_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35tcpg236-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_chess_display_0_0_vga_controller is
  port (
    pixel_tick : out STD_LOGIC;
    \row_reg[0]\ : out STD_LOGIC;
    \square_y_reg[0]\ : out STD_LOGIC;
    \square_x_reg[5]\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    hsync : out STD_LOGIC;
    color : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \col_reg[0]\ : out STD_LOGIC;
    vsync : out STD_LOGIC;
    clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 5 downto 0 );
    square_data : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \square_y_reg[5]\ : in STD_LOGIC;
    \col_reg[0]_0\ : in STD_LOGIC;
    \square_data[6]\ : in STD_LOGIC;
    \row_reg[0]_0\ : in STD_LOGIC;
    \square_x_reg[1]\ : in STD_LOGIC;
    \square_x_reg[5]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_chess_display_0_0_vga_controller : entity is "vga_controller";
end design_1_chess_display_0_0_vga_controller;

architecture STRUCTURE of design_1_chess_display_0_0_vga_controller is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal Vsync_i_2_n_0 : STD_LOGIC;
  signal cnt : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal data0 : STD_LOGIC_VECTOR ( 9 downto 3 );
  signal on_board : STD_LOGIC;
  signal on_board0 : STD_LOGIC;
  signal \^pixel_tick\ : STD_LOGIC;
  signal pixel_tick_i_1_n_0 : STD_LOGIC;
  signal \row[2]_i_3_n_0\ : STD_LOGIC;
  signal \row[2]_i_4_n_0\ : STD_LOGIC;
  signal \square_x[5]_i_3_n_0\ : STD_LOGIC;
  signal \square_y[5]_i_3_n_0\ : STD_LOGIC;
  signal \square_y[5]_i_4_n_0\ : STD_LOGIC;
  signal \square_y[5]_i_5_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_4_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_5_n_0\ : STD_LOGIC;
  signal x : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \x[2]_i_2_n_0\ : STD_LOGIC;
  signal \x[6]_i_3_n_0\ : STD_LOGIC;
  signal \x[9]_i_2_n_0\ : STD_LOGIC;
  signal \x[9]_i_3_n_0\ : STD_LOGIC;
  signal \x[9]_i_5_n_0\ : STD_LOGIC;
  signal x_0 : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal y : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \y[2]_i_2_n_0\ : STD_LOGIC;
  signal \y[3]_i_2_n_0\ : STD_LOGIC;
  signal \y[4]_i_2_n_0\ : STD_LOGIC;
  signal \y[5]_i_2_n_0\ : STD_LOGIC;
  signal \y[6]_i_2_n_0\ : STD_LOGIC;
  signal \y[7]_i_2_n_0\ : STD_LOGIC;
  signal \y[8]_i_2_n_0\ : STD_LOGIC;
  signal \y[9]_i_3_n_0\ : STD_LOGIC;
  signal \y[9]_i_4_n_0\ : STD_LOGIC;
  signal \y[9]_i_5_n_0\ : STD_LOGIC;
  signal \y[9]_i_6_n_0\ : STD_LOGIC;
  signal \y[9]_i_7_n_0\ : STD_LOGIC;
  signal \y[9]_i_8_n_0\ : STD_LOGIC;
  signal y_1 : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of Vsync_i_2 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of pixel_tick_i_1 : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \row[2]_i_4\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \square_x[5]_i_3\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \vgaBlue[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vgaRed[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_11\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_4\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_5\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \x[2]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \x[3]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \x[4]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \x[6]_i_3\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \x[7]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \x[8]_i_2\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \x[9]_i_2\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \x[9]_i_4\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \y[2]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \y[3]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \y[4]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \y[6]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \y[7]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \y[8]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \y[9]_i_3\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \y[9]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \y[9]_i_5\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \y[9]_i_7\ : label is "soft_lutpair8";
begin
  E(0) <= \^e\(0);
  pixel_tick <= \^pixel_tick\;
Hsync_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF81FFFFFFFFFFFF"
    )
        port map (
      I0 => x(6),
      I1 => x(5),
      I2 => x(4),
      I3 => x(8),
      I4 => x(7),
      I5 => x(9),
      O => hsync
    );
Vsync_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDFFFFFFFFF"
    )
        port map (
      I0 => y(3),
      I1 => y(9),
      I2 => Vsync_i_2_n_0,
      I3 => y(4),
      I4 => y(2),
      I5 => y(1),
      O => vsync
    );
Vsync_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => y(6),
      I1 => y(5),
      I2 => y(8),
      I3 => y(7),
      O => Vsync_i_2_n_0
    );
\cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt(0),
      O => \cnt[0]_i_1_n_0\
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => cnt(1),
      I1 => cnt(0),
      O => \cnt[1]_i_1_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \cnt[0]_i_1_n_0\,
      Q => cnt(0),
      R => '0'
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \cnt[1]_i_1_n_0\,
      Q => cnt(1),
      R => '0'
    );
\col[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0040000000000000"
    )
        port map (
      I0 => \square_x_reg[1]\,
      I1 => \square_x_reg[5]_0\(3),
      I2 => \^pixel_tick\,
      I3 => \square_x_reg[5]_0\(0),
      I4 => \square_x_reg[5]_0\(1),
      I5 => \square_x_reg[5]_0\(2),
      O => \col_reg[0]\
    );
pixel_tick_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => cnt(0),
      I1 => cnt(1),
      O => pixel_tick_i_1_n_0
    );
pixel_tick_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => pixel_tick_i_1_n_0,
      Q => \^pixel_tick\,
      R => '0'
    );
\row[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => \row[2]_i_3_n_0\,
      I1 => Q(0),
      I2 => Q(4),
      I3 => Q(2),
      I4 => \row[2]_i_4_n_0\,
      I5 => \y[9]_i_4_n_0\,
      O => \row_reg[0]\
    );
\row[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => x(9),
      I1 => x(4),
      I2 => Q(5),
      I3 => x(8),
      I4 => Q(3),
      I5 => Q(1),
      O => \row[2]_i_3_n_0\
    );
\row[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => x(6),
      I1 => x(5),
      I2 => x(7),
      O => \row[2]_i_4_n_0\
    );
\square_x[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000000000000"
    )
        port map (
      I0 => x(8),
      I1 => x(9),
      I2 => x(5),
      I3 => x(4),
      I4 => \square_x[5]_i_3_n_0\,
      I5 => \y[9]_i_4_n_0\,
      O => \square_x_reg[5]\
    );
\square_x[5]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => x(6),
      I1 => x(7),
      O => \square_x[5]_i_3_n_0\
    );
\square_y[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000800000000"
    )
        port map (
      I0 => \square_y[5]_i_3_n_0\,
      I1 => \y[9]_i_4_n_0\,
      I2 => x(6),
      I3 => x(5),
      I4 => x(7),
      I5 => \square_y[5]_i_4_n_0\,
      O => \square_y_reg[0]\
    );
\square_y[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000000000000000"
    )
        port map (
      I0 => y(7),
      I1 => y(8),
      I2 => y(9),
      I3 => x(8),
      I4 => x(4),
      I5 => x(9),
      O => \square_y[5]_i_3_n_0\
    );
\square_y[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000400"
    )
        port map (
      I0 => y(0),
      I1 => y(2),
      I2 => y(1),
      I3 => \square_y[5]_i_5_n_0\,
      I4 => y(5),
      I5 => y(6),
      O => \square_y[5]_i_4_n_0\
    );
\square_y[5]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => y(3),
      I1 => y(4),
      O => \square_y[5]_i_5_n_0\
    );
\vgaBlue[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => square_data(0),
      I1 => \square_y_reg[5]\,
      I2 => on_board,
      O => color(0)
    );
\vgaBlue[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"220A220A2200220A"
    )
        port map (
      I0 => on_board,
      I1 => square_data(0),
      I2 => square_data(2),
      I3 => \square_y_reg[5]\,
      I4 => \col_reg[0]_0\,
      I5 => \square_data[6]\,
      O => color(1)
    );
\vgaBlue[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"02028A8A0002888A"
    )
        port map (
      I0 => on_board,
      I1 => \square_y_reg[5]\,
      I2 => square_data(2),
      I3 => \row_reg[0]_0\,
      I4 => square_data(0),
      I5 => square_data(1),
      O => color(2)
    );
\vgaGreen[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AA0002AAAAAA02"
    )
        port map (
      I0 => on_board,
      I1 => square_data(3),
      I2 => square_data(1),
      I3 => \square_y_reg[5]\,
      I4 => square_data(2),
      I5 => square_data(0),
      O => color(3)
    );
\vgaGreen[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222AAAA222200A0"
    )
        port map (
      I0 => on_board,
      I1 => square_data(0),
      I2 => \row_reg[0]_0\,
      I3 => square_data(1),
      I4 => \square_y_reg[5]\,
      I5 => square_data(2),
      O => color(4)
    );
\vgaRed[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44CC44C0"
    )
        port map (
      I0 => square_data(0),
      I1 => on_board,
      I2 => square_data(1),
      I3 => \square_y_reg[5]\,
      I4 => square_data(2),
      O => color(5)
    );
\vgaRed[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4C4C4C4C4C4C4C40"
    )
        port map (
      I0 => square_data(0),
      I1 => on_board,
      I2 => \square_y_reg[5]\,
      I3 => square_data(2),
      I4 => \col_reg[0]_0\,
      I5 => \square_data[6]\,
      O => color(6)
    );
\vgaRed[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4C4C4C404C4C4C4C"
    )
        port map (
      I0 => square_data(0),
      I1 => on_board,
      I2 => \square_y_reg[5]\,
      I3 => square_data(2),
      I4 => square_data(1),
      I5 => square_data(3),
      O => color(7)
    );
\vgaRed[3]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15555555"
    )
        port map (
      I0 => y(9),
      I1 => y(7),
      I2 => y(8),
      I3 => y(5),
      I4 => y(6),
      O => on_board0
    );
\vgaRed[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0088008800880880"
    )
        port map (
      I0 => \vgaRed[3]_i_4_n_0\,
      I1 => \vgaRed[3]_i_5_n_0\,
      I2 => x(8),
      I3 => x(9),
      I4 => x(7),
      I5 => x(6),
      O => on_board
    );
\vgaRed[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2AAA"
    )
        port map (
      I0 => on_board0,
      I1 => x(5),
      I2 => x(9),
      I3 => x(4),
      O => \vgaRed[3]_i_4_n_0\
    );
\vgaRed[3]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => x(7),
      I1 => x(9),
      I2 => x(8),
      I3 => x(5),
      I4 => x(4),
      O => \vgaRed[3]_i_5_n_0\
    );
\x[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFDF"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => x(0),
      O => x_0(0)
    );
\x[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FEFE00"
    )
        port map (
      I0 => \x[2]_i_2_n_0\,
      I1 => \x[9]_i_2_n_0\,
      I2 => \x[9]_i_3_n_0\,
      I3 => x(1),
      I4 => x(0),
      O => x_0(1)
    );
\x[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFE00FE00FE00"
    )
        port map (
      I0 => \x[2]_i_2_n_0\,
      I1 => \x[9]_i_2_n_0\,
      I2 => \x[9]_i_3_n_0\,
      I3 => x(2),
      I4 => x(1),
      I5 => x(0),
      O => x_0(2)
    );
\x[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DF"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      O => \x[2]_i_2_n_0\
    );
\x[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(3),
      O => x_0(3)
    );
\x[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => x(1),
      I1 => x(0),
      I2 => x(2),
      I3 => x(3),
      O => data0(3)
    );
\x[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(4),
      O => x_0(4)
    );
\x[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => x(2),
      I1 => x(0),
      I2 => x(1),
      I3 => x(3),
      I4 => x(4),
      O => data0(4)
    );
\x[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(5),
      O => x_0(5)
    );
\x[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => x(3),
      I1 => x(1),
      I2 => x(0),
      I3 => x(2),
      I4 => x(4),
      I5 => x(5),
      O => data0(5)
    );
\x[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(6),
      O => x_0(6)
    );
\x[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => x(4),
      I1 => x(2),
      I2 => \x[6]_i_3_n_0\,
      I3 => x(3),
      I4 => x(5),
      I5 => x(6),
      O => data0(6)
    );
\x[6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => x(1),
      I1 => x(0),
      O => \x[6]_i_3_n_0\
    );
\x[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(7),
      O => x_0(7)
    );
\x[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \x[9]_i_5_n_0\,
      I1 => x(6),
      I2 => x(7),
      O => data0(7)
    );
\x[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(8),
      O => x_0(8)
    );
\x[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => x(6),
      I1 => \x[9]_i_5_n_0\,
      I2 => x(7),
      I3 => x(8),
      O => data0(8)
    );
\x[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFDF00000000"
    )
        port map (
      I0 => x(8),
      I1 => x(7),
      I2 => x(9),
      I3 => \x[9]_i_2_n_0\,
      I4 => \x[9]_i_3_n_0\,
      I5 => data0(9),
      O => x_0(9)
    );
\x[9]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF5DFF"
    )
        port map (
      I0 => x(8),
      I1 => x(6),
      I2 => x(7),
      I3 => x(4),
      I4 => x(5),
      O => \x[9]_i_2_n_0\
    );
\x[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7FFF7FFF7FFF"
    )
        port map (
      I0 => x(0),
      I1 => x(1),
      I2 => x(2),
      I3 => x(5),
      I4 => x(3),
      I5 => x(4),
      O => \x[9]_i_3_n_0\
    );
\x[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => x(7),
      I1 => \x[9]_i_5_n_0\,
      I2 => x(6),
      I3 => x(8),
      I4 => x(9),
      O => data0(9)
    );
\x[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => x(5),
      I1 => x(3),
      I2 => x(1),
      I3 => x(0),
      I4 => x(2),
      I5 => x(4),
      O => \x[9]_i_5_n_0\
    );
\x_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(0),
      Q => x(0),
      R => '0'
    );
\x_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(1),
      Q => x(1),
      R => '0'
    );
\x_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(2),
      Q => x(2),
      R => '0'
    );
\x_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(3),
      Q => x(3),
      R => '0'
    );
\x_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(4),
      Q => x(4),
      R => '0'
    );
\x_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(5),
      Q => x(5),
      R => '0'
    );
\x_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(6),
      Q => x(6),
      R => '0'
    );
\x_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(7),
      Q => x(7),
      R => '0'
    );
\x_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(8),
      Q => x(8),
      R => '0'
    );
\x_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^pixel_tick\,
      D => x_0(9),
      Q => x(9),
      R => '0'
    );
\y[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFEF"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => y(0),
      O => y_1(0)
    );
\y[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FEFE00"
    )
        port map (
      I0 => \y[2]_i_2_n_0\,
      I1 => \y[9]_i_5_n_0\,
      I2 => \y[9]_i_6_n_0\,
      I3 => y(1),
      I4 => y(0),
      O => y_1(1)
    );
\y[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFE00FE00FE00"
    )
        port map (
      I0 => \y[2]_i_2_n_0\,
      I1 => \y[9]_i_5_n_0\,
      I2 => \y[9]_i_6_n_0\,
      I3 => y(2),
      I4 => y(1),
      I5 => y(0),
      O => y_1(2)
    );
\y[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      O => \y[2]_i_2_n_0\
    );
\y[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[3]_i_2_n_0\,
      O => y_1(3)
    );
\y[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => y(1),
      I1 => y(0),
      I2 => y(2),
      I3 => y(3),
      O => \y[3]_i_2_n_0\
    );
\y[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[4]_i_2_n_0\,
      O => y_1(4)
    );
\y[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => y(2),
      I1 => y(0),
      I2 => y(1),
      I3 => y(3),
      I4 => y(4),
      O => \y[4]_i_2_n_0\
    );
\y[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[5]_i_2_n_0\,
      O => y_1(5)
    );
\y[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => y(3),
      I1 => y(1),
      I2 => y(0),
      I3 => y(2),
      I4 => y(4),
      I5 => y(5),
      O => \y[5]_i_2_n_0\
    );
\y[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[6]_i_2_n_0\,
      O => y_1(6)
    );
\y[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \y[9]_i_8_n_0\,
      I1 => y(6),
      O => \y[6]_i_2_n_0\
    );
\y[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[7]_i_2_n_0\,
      O => y_1(7)
    );
\y[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \y[9]_i_8_n_0\,
      I1 => y(6),
      I2 => y(7),
      O => \y[7]_i_2_n_0\
    );
\y[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[8]_i_2_n_0\,
      O => y_1(8)
    );
\y[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => y(6),
      I1 => \y[9]_i_8_n_0\,
      I2 => y(7),
      I3 => y(8),
      O => \y[8]_i_2_n_0\
    );
\y[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001000000000"
    )
        port map (
      I0 => x(5),
      I1 => x(6),
      I2 => x(8),
      I3 => x(7),
      I4 => \y[9]_i_3_n_0\,
      I5 => \y[9]_i_4_n_0\,
      O => \^e\(0)
    );
\y[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFEF00000000"
    )
        port map (
      I0 => y(8),
      I1 => y(7),
      I2 => y(9),
      I3 => \y[9]_i_5_n_0\,
      I4 => \y[9]_i_6_n_0\,
      I5 => \y[9]_i_7_n_0\,
      O => y_1(9)
    );
\y[9]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => x(9),
      I1 => x(4),
      O => \y[9]_i_3_n_0\
    );
\y[9]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^pixel_tick\,
      I1 => x(1),
      I2 => x(0),
      I3 => x(3),
      I4 => x(2),
      O => \y[9]_i_4_n_0\
    );
\y[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFAE"
    )
        port map (
      I0 => y(8),
      I1 => y(6),
      I2 => y(7),
      I3 => y(5),
      I4 => y(4),
      O => \y[9]_i_5_n_0\
    );
\y[9]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FDFFFDFFFDFDFDFF"
    )
        port map (
      I0 => y(2),
      I1 => y(1),
      I2 => y(0),
      I3 => y(5),
      I4 => y(3),
      I5 => y(4),
      O => \y[9]_i_6_n_0\
    );
\y[9]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => y(7),
      I1 => \y[9]_i_8_n_0\,
      I2 => y(6),
      I3 => y(8),
      I4 => y(9),
      O => \y[9]_i_7_n_0\
    );
\y[9]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => y(5),
      I1 => y(3),
      I2 => y(1),
      I3 => y(0),
      I4 => y(2),
      I5 => y(4),
      O => \y[9]_i_8_n_0\
    );
\y_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(0),
      Q => y(0),
      R => '0'
    );
\y_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(1),
      Q => y(1),
      R => '0'
    );
\y_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(2),
      Q => y(2),
      R => '0'
    );
\y_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(3),
      Q => y(3),
      R => '0'
    );
\y_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(4),
      Q => y(4),
      R => '0'
    );
\y_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(5),
      Q => y(5),
      R => '0'
    );
\y_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(6),
      Q => y(6),
      R => '0'
    );
\y_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(7),
      Q => y(7),
      R => '0'
    );
\y_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(8),
      Q => y(8),
      R => '0'
    );
\y_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \^e\(0),
      D => y_1(9),
      Q => y(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_chess_display_0_0_chess_display is
  port (
    square_addr : out STD_LOGIC_VECTOR ( 5 downto 0 );
    vgaRed : out STD_LOGIC_VECTOR ( 2 downto 0 );
    vgaGreen : out STD_LOGIC_VECTOR ( 1 downto 0 );
    vgaBlue : out STD_LOGIC_VECTOR ( 2 downto 0 );
    Hsync : out STD_LOGIC;
    Vsync : out STD_LOGIC;
    clk : in STD_LOGIC;
    square_data : in STD_LOGIC_VECTOR ( 6 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_chess_display_0_0_chess_display : entity is "chess_display";
end design_1_chess_display_0_0_chess_display;

architecture STRUCTURE of design_1_chess_display_0_0_chess_display is
  signal \col[0]_i_1_n_0\ : STD_LOGIC;
  signal \col[1]_i_1_n_0\ : STD_LOGIC;
  signal \col[2]_i_1_n_0\ : STD_LOGIC;
  signal \col[2]_i_3_n_0\ : STD_LOGIC;
  signal color : STD_LOGIC_VECTOR ( 11 downto 1 );
  signal \^hsync\ : STD_LOGIC;
  signal pixel_tick : STD_LOGIC;
  signal row : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \row[0]_i_1_n_0\ : STD_LOGIC;
  signal \row[1]_i_1_n_0\ : STD_LOGIC;
  signal \row[2]_i_1_n_0\ : STD_LOGIC;
  signal \shape_row__98\ : STD_LOGIC_VECTOR ( 6 downto 1 );
  signal shape_y0 : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \^square_addr\ : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal square_x : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \square_x_reg_n_0_[0]\ : STD_LOGIC;
  signal \square_x_reg_n_0_[1]\ : STD_LOGIC;
  signal \square_x_reg_n_0_[2]\ : STD_LOGIC;
  signal \square_x_reg_n_0_[3]\ : STD_LOGIC;
  signal \square_x_reg_n_0_[4]\ : STD_LOGIC;
  signal \square_x_reg_n_0_[5]\ : STD_LOGIC;
  signal square_y : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \square_y_reg_n_0_[0]\ : STD_LOGIC;
  signal \square_y_reg_n_0_[1]\ : STD_LOGIC;
  signal \square_y_reg_n_0_[2]\ : STD_LOGIC;
  signal \square_y_reg_n_0_[3]\ : STD_LOGIC;
  signal \square_y_reg_n_0_[4]\ : STD_LOGIC;
  signal \square_y_reg_n_0_[5]\ : STD_LOGIC;
  signal \vgaGreen[2]_i_2_n_0\ : STD_LOGIC;
  signal \vgaRed[2]_i_2_n_0\ : STD_LOGIC;
  signal \vgaRed[2]_i_3_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_10_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_12_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_13_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_15_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_18_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_19_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_20_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_22_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_26_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_27_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_28_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_29_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_3_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_6_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_7_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_8_n_0\ : STD_LOGIC;
  signal \vgaRed[3]_i_9_n_0\ : STD_LOGIC;
  signal vga_n_1 : STD_LOGIC;
  signal vga_n_14 : STD_LOGIC;
  signal vga_n_2 : STD_LOGIC;
  signal vga_n_3 : STD_LOGIC;
  signal vga_n_4 : STD_LOGIC;
  signal \^vsync\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \col[0]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \col[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \col[2]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \col[2]_i_3\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \row[0]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \row[1]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \row[2]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \square_addr[5]_INST_0\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \square_x[0]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \square_x[1]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \square_y[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \square_y[1]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \vgaGreen[2]_i_2\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_12\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_13\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_18\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_19\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_20\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_24\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_25\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_26\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_27\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_29\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \vgaRed[3]_i_7\ : label is "soft_lutpair16";
begin
  square_addr(5 downto 0) <= \^square_addr\(5 downto 0);
Hsync_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => \^hsync\,
      Q => Hsync,
      R => '0'
    );
Vsync_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => \^vsync\,
      Q => Vsync,
      R => '0'
    );
\col[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \^square_addr\(0),
      I1 => vga_n_14,
      I2 => vga_n_3,
      O => \col[0]_i_1_n_0\
    );
\col[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => \^square_addr\(1),
      I1 => vga_n_14,
      I2 => \^square_addr\(0),
      I3 => vga_n_3,
      O => \col[1]_i_1_n_0\
    );
\col[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006AAA"
    )
        port map (
      I0 => \^square_addr\(2),
      I1 => vga_n_14,
      I2 => \^square_addr\(1),
      I3 => \^square_addr\(0),
      I4 => vga_n_3,
      O => \col[2]_i_1_n_0\
    );
\col[2]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \square_x_reg_n_0_[1]\,
      I1 => \square_x_reg_n_0_[0]\,
      O => \col[2]_i_3_n_0\
    );
\col_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \col[0]_i_1_n_0\,
      Q => \^square_addr\(0),
      R => '0'
    );
\col_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \col[1]_i_1_n_0\,
      Q => \^square_addr\(1),
      R => '0'
    );
\col_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \col[2]_i_1_n_0\,
      Q => \^square_addr\(2),
      R => '0'
    );
\row[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => row(0),
      I1 => vga_n_1,
      I2 => vga_n_2,
      O => \row[0]_i_1_n_0\
    );
\row[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => row(1),
      I1 => vga_n_1,
      I2 => row(0),
      I3 => vga_n_2,
      O => \row[1]_i_1_n_0\
    );
\row[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006AAA"
    )
        port map (
      I0 => row(2),
      I1 => vga_n_1,
      I2 => row(1),
      I3 => row(0),
      I4 => vga_n_2,
      O => \row[2]_i_1_n_0\
    );
\row_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \row[0]_i_1_n_0\,
      Q => row(0),
      R => '0'
    );
\row_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \row[1]_i_1_n_0\,
      Q => row(1),
      R => '0'
    );
\row_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \row[2]_i_1_n_0\,
      Q => row(2),
      R => '0'
    );
\square_addr[5]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => row(0),
      O => \^square_addr\(3)
    );
\square_addr[6]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => row(1),
      O => \^square_addr\(4)
    );
\square_addr[7]_INST_0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => row(2),
      O => \^square_addr\(5)
    );
\square_x[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \square_x_reg_n_0_[0]\,
      O => square_x(0)
    );
\square_x[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \square_x_reg_n_0_[1]\,
      I1 => \square_x_reg_n_0_[0]\,
      O => square_x(1)
    );
\square_x[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555AAAAAAAAAAAA"
    )
        port map (
      I0 => \square_x_reg_n_0_[2]\,
      I1 => \square_x_reg_n_0_[4]\,
      I2 => \square_x_reg_n_0_[5]\,
      I3 => \square_x_reg_n_0_[3]\,
      I4 => \square_x_reg_n_0_[1]\,
      I5 => \square_x_reg_n_0_[0]\,
      O => square_x(2)
    );
\square_x[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"15AAFF00FF00FF00"
    )
        port map (
      I0 => \square_x_reg_n_0_[2]\,
      I1 => \square_x_reg_n_0_[4]\,
      I2 => \square_x_reg_n_0_[5]\,
      I3 => \square_x_reg_n_0_[3]\,
      I4 => \square_x_reg_n_0_[1]\,
      I5 => \square_x_reg_n_0_[0]\,
      O => square_x(3)
    );
\square_x[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7FFF80008000"
    )
        port map (
      I0 => \square_x_reg_n_0_[3]\,
      I1 => \square_x_reg_n_0_[1]\,
      I2 => \square_x_reg_n_0_[0]\,
      I3 => \square_x_reg_n_0_[2]\,
      I4 => \square_x_reg_n_0_[5]\,
      I5 => \square_x_reg_n_0_[4]\,
      O => square_x(4)
    );
\square_x[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5FFFFFFF80000000"
    )
        port map (
      I0 => \square_x_reg_n_0_[4]\,
      I1 => \square_x_reg_n_0_[2]\,
      I2 => \square_x_reg_n_0_[0]\,
      I3 => \square_x_reg_n_0_[1]\,
      I4 => \square_x_reg_n_0_[3]\,
      I5 => \square_x_reg_n_0_[5]\,
      O => square_x(5)
    );
\square_x_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(0),
      Q => \square_x_reg_n_0_[0]\,
      R => vga_n_3
    );
\square_x_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(1),
      Q => \square_x_reg_n_0_[1]\,
      R => vga_n_3
    );
\square_x_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(2),
      Q => \square_x_reg_n_0_[2]\,
      R => vga_n_3
    );
\square_x_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(3),
      Q => \square_x_reg_n_0_[3]\,
      R => vga_n_3
    );
\square_x_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(4),
      Q => \square_x_reg_n_0_[4]\,
      R => vga_n_3
    );
\square_x_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => square_x(5),
      Q => \square_x_reg_n_0_[5]\,
      R => vga_n_3
    );
\square_y[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \square_y_reg_n_0_[0]\,
      O => square_y(0)
    );
\square_y[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[0]\,
      O => square_y(1)
    );
\square_y[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5555FFFF2AAA0000"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[3]\,
      I2 => \square_y_reg_n_0_[4]\,
      I3 => \square_y_reg_n_0_[5]\,
      I4 => \square_y_reg_n_0_[0]\,
      I5 => \square_y_reg_n_0_[2]\,
      O => square_y(2)
    );
\square_y[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6666CCCC4CCCCCCC"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[3]\,
      I2 => \square_y_reg_n_0_[4]\,
      I3 => \square_y_reg_n_0_[5]\,
      I4 => \square_y_reg_n_0_[0]\,
      I5 => \square_y_reg_n_0_[2]\,
      O => square_y(3)
    );
\square_y[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7878F0F070F0F0F0"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[3]\,
      I2 => \square_y_reg_n_0_[4]\,
      I3 => \square_y_reg_n_0_[5]\,
      I4 => \square_y_reg_n_0_[0]\,
      I5 => \square_y_reg_n_0_[2]\,
      O => square_y(4)
    );
\square_y[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5FFFFFFF80000000"
    )
        port map (
      I0 => \square_y_reg_n_0_[4]\,
      I1 => \square_y_reg_n_0_[2]\,
      I2 => \square_y_reg_n_0_[0]\,
      I3 => \square_y_reg_n_0_[1]\,
      I4 => \square_y_reg_n_0_[3]\,
      I5 => \square_y_reg_n_0_[5]\,
      O => square_y(5)
    );
\square_y_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(0),
      Q => \square_y_reg_n_0_[0]\,
      R => vga_n_2
    );
\square_y_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(1),
      Q => \square_y_reg_n_0_[1]\,
      R => vga_n_2
    );
\square_y_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(2),
      Q => \square_y_reg_n_0_[2]\,
      R => vga_n_2
    );
\square_y_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(3),
      Q => \square_y_reg_n_0_[3]\,
      R => vga_n_2
    );
\square_y_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(4),
      Q => \square_y_reg_n_0_[4]\,
      R => vga_n_2
    );
\square_y_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vga_n_4,
      D => square_y(5),
      Q => \square_y_reg_n_0_[5]\,
      R => vga_n_2
    );
vga: entity work.design_1_chess_display_0_0_vga_controller
     port map (
      E(0) => vga_n_4,
      Q(5) => \square_y_reg_n_0_[5]\,
      Q(4) => \square_y_reg_n_0_[4]\,
      Q(3) => \square_y_reg_n_0_[3]\,
      Q(2) => \square_y_reg_n_0_[2]\,
      Q(1) => \square_y_reg_n_0_[1]\,
      Q(0) => \square_y_reg_n_0_[0]\,
      clk => clk,
      \col_reg[0]\ => vga_n_14,
      \col_reg[0]_0\ => \vgaRed[2]_i_2_n_0\,
      color(7 downto 5) => color(11 downto 9),
      color(4 downto 3) => color(6 downto 5),
      color(2 downto 0) => color(3 downto 1),
      hsync => \^hsync\,
      pixel_tick => pixel_tick,
      \row_reg[0]\ => vga_n_1,
      \row_reg[0]_0\ => \vgaGreen[2]_i_2_n_0\,
      square_data(3 downto 0) => square_data(6 downto 3),
      \square_data[6]\ => \vgaRed[2]_i_3_n_0\,
      \square_x_reg[1]\ => \col[2]_i_3_n_0\,
      \square_x_reg[5]\ => vga_n_3,
      \square_x_reg[5]_0\(3) => \square_x_reg_n_0_[5]\,
      \square_x_reg[5]_0\(2) => \square_x_reg_n_0_[4]\,
      \square_x_reg[5]_0\(1) => \square_x_reg_n_0_[3]\,
      \square_x_reg[5]_0\(0) => \square_x_reg_n_0_[2]\,
      \square_y_reg[0]\ => vga_n_2,
      \square_y_reg[5]\ => \vgaRed[3]_i_3_n_0\,
      vsync => \^vsync\
    );
\vgaBlue_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(1),
      Q => vgaBlue(0),
      R => '0'
    );
\vgaBlue_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(2),
      Q => vgaBlue(1),
      R => '0'
    );
\vgaBlue_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(3),
      Q => vgaBlue(2),
      R => '0'
    );
\vgaGreen[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BE"
    )
        port map (
      I0 => square_data(6),
      I1 => row(0),
      I2 => \^square_addr\(0),
      O => \vgaGreen[2]_i_2_n_0\
    );
\vgaGreen_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(5),
      Q => vgaGreen(0),
      R => '0'
    );
\vgaGreen_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(6),
      Q => vgaGreen(1),
      R => '0'
    );
\vgaRed[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \^square_addr\(0),
      I1 => row(0),
      O => \vgaRed[2]_i_2_n_0\
    );
\vgaRed[2]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => square_data(4),
      I1 => square_data(6),
      O => \vgaRed[2]_i_3_n_0\
    );
\vgaRed[3]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEAEFAFAFEAEFAAA"
    )
        port map (
      I0 => \vgaRed[3]_i_20_n_0\,
      I1 => \shape_row__98\(1),
      I2 => \vgaRed[3]_i_19_n_0\,
      I3 => \vgaRed[3]_i_22_n_0\,
      I4 => \vgaRed[3]_i_18_n_0\,
      I5 => \shape_row__98\(2),
      O => \vgaRed[3]_i_10_n_0\
    );
\vgaRed[3]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF7F80"
    )
        port map (
      I0 => \square_x_reg_n_0_[3]\,
      I1 => \square_x_reg_n_0_[2]\,
      I2 => \square_x_reg_n_0_[1]\,
      I3 => \square_x_reg_n_0_[5]\,
      I4 => \square_x_reg_n_0_[4]\,
      O => \vgaRed[3]_i_12_n_0\
    );
\vgaRed[3]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \square_y_reg_n_0_[3]\,
      I1 => \square_y_reg_n_0_[1]\,
      I2 => \square_y_reg_n_0_[2]\,
      O => \vgaRed[3]_i_13_n_0\
    );
\vgaRed[3]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"10219AA2AAA00088"
    )
        port map (
      I0 => shape_y0(3),
      I1 => square_data(0),
      I2 => shape_y0(2),
      I3 => \vgaRed[3]_i_26_n_0\,
      I4 => square_data(1),
      I5 => square_data(2),
      O => \shape_row__98\(6)
    );
\vgaRed[3]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2800000000000000"
    )
        port map (
      I0 => \vgaRed[3]_i_19_n_0\,
      I1 => square_data(1),
      I2 => square_data(2),
      I3 => \vgaRed[3]_i_18_n_0\,
      I4 => \vgaRed[3]_i_26_n_0\,
      I5 => \vgaRed[3]_i_27_n_0\,
      O => \vgaRed[3]_i_15_n_0\
    );
\vgaRed[3]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555FEFFFFFEA8AA"
    )
        port map (
      I0 => square_data(2),
      I1 => shape_y0(3),
      I2 => shape_y0(2),
      I3 => \vgaRed[3]_i_26_n_0\,
      I4 => square_data(1),
      I5 => square_data(0),
      O => \shape_row__98\(4)
    );
\vgaRed[3]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00EBA3BAF3EEBB00"
    )
        port map (
      I0 => shape_y0(3),
      I1 => \vgaRed[3]_i_26_n_0\,
      I2 => shape_y0(2),
      I3 => square_data(2),
      I4 => square_data(1),
      I5 => square_data(0),
      O => \shape_row__98\(5)
    );
\vgaRed[3]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \square_x_reg_n_0_[2]\,
      I1 => \square_x_reg_n_0_[1]\,
      O => \vgaRed[3]_i_18_n_0\
    );
\vgaRed[3]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"87"
    )
        port map (
      I0 => \square_x_reg_n_0_[2]\,
      I1 => \square_x_reg_n_0_[1]\,
      I2 => \square_x_reg_n_0_[3]\,
      O => \vgaRed[3]_i_19_n_0\
    );
\vgaRed[3]_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000060"
    )
        port map (
      I0 => \square_x_reg_n_0_[2]\,
      I1 => \square_x_reg_n_0_[1]\,
      I2 => \square_x_reg_n_0_[3]\,
      I3 => square_data(1),
      I4 => \vgaRed[3]_i_28_n_0\,
      O => \vgaRed[3]_i_20_n_0\
    );
\vgaRed[3]_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"50B03CA240905282"
    )
        port map (
      I0 => square_data(1),
      I1 => \vgaRed[3]_i_26_n_0\,
      I2 => shape_y0(3),
      I3 => square_data(2),
      I4 => square_data(0),
      I5 => shape_y0(2),
      O => \shape_row__98\(1)
    );
\vgaRed[3]_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222A8AA28AA8088"
    )
        port map (
      I0 => \vgaRed[3]_i_18_n_0\,
      I1 => square_data(1),
      I2 => shape_y0(3),
      I3 => \vgaRed[3]_i_29_n_0\,
      I4 => square_data(0),
      I5 => square_data(2),
      O => \vgaRed[3]_i_22_n_0\
    );
\vgaRed[3]_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"77EE376E21AE060E"
    )
        port map (
      I0 => square_data(1),
      I1 => square_data(2),
      I2 => \vgaRed[3]_i_26_n_0\,
      I3 => square_data(0),
      I4 => shape_y0(2),
      I5 => shape_y0(3),
      O => \shape_row__98\(2)
    );
\vgaRed[3]_i_24\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[2]\,
      I2 => \square_y_reg_n_0_[3]\,
      O => shape_y0(3)
    );
\vgaRed[3]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[2]\,
      O => shape_y0(2)
    );
\vgaRed[3]_i_26\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \square_y_reg_n_0_[2]\,
      I1 => \square_y_reg_n_0_[1]\,
      I2 => \square_y_reg_n_0_[3]\,
      I3 => \square_y_reg_n_0_[4]\,
      O => \vgaRed[3]_i_26_n_0\
    );
\vgaRed[3]_i_27\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"001E6000"
    )
        port map (
      I0 => \square_y_reg_n_0_[1]\,
      I1 => \square_y_reg_n_0_[2]\,
      I2 => \square_y_reg_n_0_[3]\,
      I3 => square_data(1),
      I4 => square_data(0),
      O => \vgaRed[3]_i_27_n_0\
    );
\vgaRed[3]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF7777FFFFFFFFF"
    )
        port map (
      I0 => square_data(0),
      I1 => square_data(2),
      I2 => \square_y_reg_n_0_[2]\,
      I3 => \square_y_reg_n_0_[1]\,
      I4 => \square_y_reg_n_0_[3]\,
      I5 => \square_y_reg_n_0_[4]\,
      O => \vgaRed[3]_i_28_n_0\
    );
\vgaRed[3]_i_29\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"600A"
    )
        port map (
      I0 => \square_y_reg_n_0_[4]\,
      I1 => \square_y_reg_n_0_[3]\,
      I2 => \square_y_reg_n_0_[2]\,
      I3 => \square_y_reg_n_0_[1]\,
      O => \vgaRed[3]_i_29_n_0\
    );
\vgaRed[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A2A2A20080808000"
    )
        port map (
      I0 => \vgaRed[3]_i_6_n_0\,
      I1 => \vgaRed[3]_i_7_n_0\,
      I2 => \vgaRed[3]_i_8_n_0\,
      I3 => square_data(0),
      I4 => \vgaRed[3]_i_9_n_0\,
      I5 => \vgaRed[3]_i_10_n_0\,
      O => \vgaRed[3]_i_3_n_0\
    );
\vgaRed[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000A0A0A00828282"
    )
        port map (
      I0 => \vgaRed[3]_i_12_n_0\,
      I1 => \vgaRed[3]_i_13_n_0\,
      I2 => \square_y_reg_n_0_[5]\,
      I3 => \square_x_reg_n_0_[5]\,
      I4 => \square_x_reg_n_0_[4]\,
      I5 => \square_y_reg_n_0_[4]\,
      O => \vgaRed[3]_i_6_n_0\
    );
\vgaRed[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \square_x_reg_n_0_[1]\,
      I1 => \square_x_reg_n_0_[2]\,
      I2 => \square_x_reg_n_0_[3]\,
      I3 => \square_x_reg_n_0_[4]\,
      O => \vgaRed[3]_i_7_n_0\
    );
\vgaRed[3]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCCCEEEEFFCCFCFC"
    )
        port map (
      I0 => \shape_row__98\(6),
      I1 => \vgaRed[3]_i_15_n_0\,
      I2 => \shape_row__98\(4),
      I3 => \shape_row__98\(5),
      I4 => \vgaRed[3]_i_18_n_0\,
      I5 => \vgaRed[3]_i_19_n_0\,
      O => \vgaRed[3]_i_8_n_0\
    );
\vgaRed[3]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => square_data(1),
      I1 => square_data(2),
      O => \vgaRed[3]_i_9_n_0\
    );
\vgaRed_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(9),
      Q => vgaRed(0),
      R => '0'
    );
\vgaRed_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(10),
      Q => vgaRed(1),
      R => '0'
    );
\vgaRed_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => pixel_tick,
      D => color(11),
      Q => vgaRed(2),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_chess_display_0_0 is
  port (
    clk : in STD_LOGIC;
    square_data : in STD_LOGIC_VECTOR ( 31 downto 0 );
    square_addr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    vgaRed : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vgaGreen : out STD_LOGIC_VECTOR ( 3 downto 0 );
    vgaBlue : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Hsync : out STD_LOGIC;
    Vsync : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_chess_display_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_chess_display_0_0 : entity is "design_1_chess_display_0_0,chess_display,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_chess_display_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_chess_display_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_chess_display_0_0 : entity is "chess_display,Vivado 2018.2";
end design_1_chess_display_0_0;

architecture STRUCTURE of design_1_chess_display_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^square_addr\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \^vgablue\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^vgagreen\ : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal \^vgared\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN /clk_wiz_1_clk_out1";
begin
  square_addr(31) <= \<const0>\;
  square_addr(30) <= \<const0>\;
  square_addr(29) <= \<const0>\;
  square_addr(28) <= \<const0>\;
  square_addr(27) <= \<const0>\;
  square_addr(26) <= \<const0>\;
  square_addr(25) <= \<const0>\;
  square_addr(24) <= \<const0>\;
  square_addr(23) <= \<const0>\;
  square_addr(22) <= \<const0>\;
  square_addr(21) <= \<const0>\;
  square_addr(20) <= \<const0>\;
  square_addr(19) <= \<const0>\;
  square_addr(18) <= \<const0>\;
  square_addr(17) <= \<const0>\;
  square_addr(16) <= \<const0>\;
  square_addr(15) <= \<const0>\;
  square_addr(14) <= \<const0>\;
  square_addr(13) <= \<const0>\;
  square_addr(12) <= \<const0>\;
  square_addr(11) <= \<const0>\;
  square_addr(10) <= \<const0>\;
  square_addr(9) <= \<const0>\;
  square_addr(8) <= \<const0>\;
  square_addr(7 downto 2) <= \^square_addr\(7 downto 2);
  square_addr(1) <= \<const0>\;
  square_addr(0) <= \<const0>\;
  vgaBlue(3 downto 2) <= \^vgablue\(3 downto 2);
  vgaBlue(1) <= \^vgablue\(0);
  vgaBlue(0) <= \^vgablue\(0);
  vgaGreen(3 downto 1) <= \^vgagreen\(3 downto 1);
  vgaGreen(0) <= \^vgared\(0);
  vgaRed(3) <= \^vgared\(3);
  vgaRed(2) <= \^vgagreen\(3);
  vgaRed(1) <= \^vgared\(0);
  vgaRed(0) <= \^vgared\(0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_chess_display_0_0_chess_display
     port map (
      Hsync => Hsync,
      Vsync => Vsync,
      clk => clk,
      square_addr(5 downto 0) => \^square_addr\(7 downto 2),
      square_data(6 downto 0) => square_data(6 downto 0),
      vgaBlue(2 downto 1) => \^vgablue\(3 downto 2),
      vgaBlue(0) => \^vgablue\(0),
      vgaGreen(1 downto 0) => \^vgagreen\(2 downto 1),
      vgaRed(2) => \^vgared\(3),
      vgaRed(1) => \^vgagreen\(3),
      vgaRed(0) => \^vgared\(0)
    );
end STRUCTURE;
