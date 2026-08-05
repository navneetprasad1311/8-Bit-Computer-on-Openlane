###############################################################################
# Created by write_sdc
# Tue Aug  4 10:51:03 2026
###############################################################################
current_design cpu_top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 25.0000 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {RAM_rst}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[0]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[1]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[2]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[3]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[4]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[5]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[6]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {enter_data[7]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {inp_loaded}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {load_btn}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {reset}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {start}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {sw_addr[0]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {sw_addr[1]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {sw_addr[2]}]
set_input_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {sw_addr[3]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {halt}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {inp_req}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[0]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[1]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[2]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[3]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[4]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[5]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[6]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {out_display[7]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {pc_disp[0]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {pc_disp[1]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {pc_disp[2]}]
set_output_delay 5.0000 -clock [get_clocks {clk}] -add_delay [get_ports {pc_disp[3]}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {halt}]
set_load -pin_load 0.0334 [get_ports {inp_req}]
set_load -pin_load 0.0334 [get_ports {out_display[7]}]
set_load -pin_load 0.0334 [get_ports {out_display[6]}]
set_load -pin_load 0.0334 [get_ports {out_display[5]}]
set_load -pin_load 0.0334 [get_ports {out_display[4]}]
set_load -pin_load 0.0334 [get_ports {out_display[3]}]
set_load -pin_load 0.0334 [get_ports {out_display[2]}]
set_load -pin_load 0.0334 [get_ports {out_display[1]}]
set_load -pin_load 0.0334 [get_ports {out_display[0]}]
set_load -pin_load 0.0334 [get_ports {pc_disp[3]}]
set_load -pin_load 0.0334 [get_ports {pc_disp[2]}]
set_load -pin_load 0.0334 [get_ports {pc_disp[1]}]
set_load -pin_load 0.0334 [get_ports {pc_disp[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {RAM_rst}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clk}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {inp_loaded}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {load_btn}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {reset}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {start}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[7]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[6]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[5]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[4]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {enter_data[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {sw_addr[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {sw_addr[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {sw_addr[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {sw_addr[0]}]
set_timing_derate -early 0.9500
set_timing_derate -late 1.0500
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.7500 [current_design]
set_max_fanout 10.0000 [current_design]
