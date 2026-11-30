# Adds the VGA display to the block design.
# Run once with Chess_Final_Project.xpr open in Vivado 2018.2:
#   source [get_property DIRECTORY [current_project]]/update_block_design.tcl

set src_dir [get_property DIRECTORY [current_project]]/Chess_Final_Project.srcs/sources_1/new
add_files -norecurse [list $src_dir/vga_controller.v $src_dir/chess_display.v]
update_compile_order -fileset sources_1

set bd_file [get_files design_1.bd]
open_bd_design $bd_file

# Block RAM: MicroBlaze writes port A, the display reads port B
create_bd_cell -type ip -vlnv xilinx.com:ip:axi_bram_ctrl:4.0 axi_bram_ctrl_0
set_property -dict [list CONFIG.PROTOCOL {AXI4LITE} CONFIG.SINGLE_PORT_BRAM {1}] [get_bd_cells axi_bram_ctrl_0]
create_bd_cell -type ip -vlnv xilinx.com:ip:blk_mem_gen:8.4 display_bram
set_property -dict [list CONFIG.Memory_Type {True_Dual_Port_RAM} CONFIG.use_bram_block {BRAM_Controller}] [get_bd_cells display_bram]
connect_bd_intf_net [get_bd_intf_pins axi_bram_ctrl_0/BRAM_PORTA] [get_bd_intf_pins display_bram/BRAM_PORTA]

# Connect the block RAM controller to the MicroBlaze
set_property CONFIG.NUM_MI {3} [get_bd_cells microblaze_0_axi_periph]
connect_bd_intf_net [get_bd_intf_pins microblaze_0_axi_periph/M02_AXI] [get_bd_intf_pins axi_bram_ctrl_0/S_AXI]
connect_bd_net [get_bd_pins clk_wiz_1/clk_out1] [get_bd_pins microblaze_0_axi_periph/M02_ACLK] [get_bd_pins axi_bram_ctrl_0/s_axi_aclk]
connect_bd_net [get_bd_pins rst_clk_wiz_1_100M/peripheral_aresetn] [get_bd_pins microblaze_0_axi_periph/M02_ARESETN] [get_bd_pins axi_bram_ctrl_0/s_axi_aresetn]
create_bd_addr_seg -range 0x00002000 -offset 0xC0000000 [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs axi_bram_ctrl_0/S_AXI/Mem0] SEG_axi_bram_ctrl_0_Mem0

# Port B is always enabled. Its write and reset inputs are tied to 0.
create_bd_cell -type module -reference chess_display chess_display_0
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_one
set_property -dict [list CONFIG.CONST_WIDTH {1} CONFIG.CONST_VAL {1}] [get_bd_cells const_one]
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_zero
set_property -dict [list CONFIG.CONST_WIDTH {1} CONFIG.CONST_VAL {0}] [get_bd_cells const_zero]
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_zero_we
set_property -dict [list CONFIG.CONST_WIDTH {4} CONFIG.CONST_VAL {0}] [get_bd_cells const_zero_we]
create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_zero_data
set_property -dict [list CONFIG.CONST_WIDTH {32} CONFIG.CONST_VAL {0}] [get_bd_cells const_zero_data]
connect_bd_net [get_bd_pins clk_wiz_1/clk_out1] [get_bd_pins chess_display_0/clk] [get_bd_pins display_bram/clkb]
connect_bd_net [get_bd_pins chess_display_0/square_addr] [get_bd_pins display_bram/addrb]
connect_bd_net [get_bd_pins display_bram/doutb] [get_bd_pins chess_display_0/square_data]
connect_bd_net [get_bd_pins const_one/dout] [get_bd_pins display_bram/enb]
connect_bd_net [get_bd_pins const_zero/dout] [get_bd_pins display_bram/rstb]
connect_bd_net [get_bd_pins const_zero_we/dout] [get_bd_pins display_bram/web]
connect_bd_net [get_bd_pins const_zero_data/dout] [get_bd_pins display_bram/dinb]

# VGA output ports, same names as the XDC file
foreach color {vgaRed vgaGreen vgaBlue} {
    create_bd_port -dir O -from 3 -to 0 $color
    connect_bd_net [get_bd_pins chess_display_0/$color] [get_bd_ports $color]
}
foreach sync {Hsync Vsync} {
    create_bd_port -dir O $sync
    connect_bd_net [get_bd_pins chess_display_0/$sync] [get_bd_ports $sync]
}

# Check, save, and update the wrapper
regenerate_bd_layout
validate_bd_design
save_bd_design
generate_target all $bd_file
make_wrapper -files $bd_file -top -force
update_compile_order -fileset sources_1
