# Adds the Pmod keypad (PmodKYPD on port JA) to the block design.
# Run once with Chess_Final_Project.xpr open in Vivado 2018.2:
#   source [get_property DIRECTORY [current_project]]/add_keypad.tcl
# Needs the Digilent vivado-library next to this project folder,
# the same place Lab 3 used.

set project_dir [get_property DIRECTORY [current_project]]
set_property ip_repo_paths [list $project_dir/../vivado-library-hotfix-PmodOLED_RGB] [current_project]
update_ip_catalog

set bd_file [get_files design_1.bd]
open_bd_design $bd_file

# Keypad IP on Pmod port JA
create_bd_cell -type ip -vlnv digilentinc.com:IP:PmodKYPD:1.0 PmodKYPD_0
set_property -dict [list CONFIG.PMOD {ja} CONFIG.USE_BOARD_FLOW {true}] [get_bd_cells PmodKYPD_0]
create_bd_intf_port -mode Master -vlnv digilentinc.com:interface:pmod_rtl:1.0 ja
connect_bd_intf_net [get_bd_intf_pins PmodKYPD_0/Pmod_out] [get_bd_intf_ports ja]

# Connect the keypad to the MicroBlaze
set_property CONFIG.NUM_MI {4} [get_bd_cells microblaze_0_axi_periph]
connect_bd_intf_net [get_bd_intf_pins microblaze_0_axi_periph/M03_AXI] [get_bd_intf_pins PmodKYPD_0/AXI_LITE_GPIO]
connect_bd_net [get_bd_pins clk_wiz_1/clk_out1] [get_bd_pins microblaze_0_axi_periph/M03_ACLK] [get_bd_pins PmodKYPD_0/s_axi_aclk]
connect_bd_net [get_bd_pins rst_clk_wiz_1_100M/peripheral_aresetn] [get_bd_pins microblaze_0_axi_periph/M03_ARESETN] [get_bd_pins PmodKYPD_0/s_axi_aresetn]
create_bd_addr_seg -range 0x00001000 -offset 0x40010000 [get_bd_addr_spaces microblaze_0/Data] [get_bd_addr_segs PmodKYPD_0/AXI_LITE_GPIO/Reg0] SEG_PmodKYPD_0_Reg0

# Check, save, and update the wrapper
regenerate_bd_layout
validate_bd_design
save_bd_design
generate_target all $bd_file
make_wrapper -files $bd_file -top -force
update_compile_order -fileset sources_1
