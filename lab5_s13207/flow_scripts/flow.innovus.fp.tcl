#  ___       _ _   
# |_ _|_ __ (_) |_ 
#  | || '_ \| | __|
#  | || | | | | |_ 
# |___|_| |_|_|\__|

source $::env(FLOW_DIR)/steps.innovus.tcl

user_init_design

create_floorplan \
    -site FreePDK45_38x28_10R_NP_162NW_34O \
    -die_size {75 100 7.5 4.5 7.5 4.5}

set input_pins [get_db [get_db ports -if {.direction == in}] .name]
set output_pins [get_db [get_db ports -if {.direction == out}] .name]

edit_pin -pin $input_pins \
    -side Left \
    -layer metal3 \
    -spread_type side \
    -fix_overlap 1

edit_pin -pin $output_pins \
    -side Right \
    -layer metal3 \
    -spread_type side \
    -fix_overlap 1

set_db add_stripes_allow_non_preferred_dir stripe
set_db add_stripes_offset_from_core false

# Left side
add_stripes \
    -nets {VSS VDD} \
    -layer metal9 \
    -direction vertical \
    -area {1 2.5 7 97.5} \
    -width 2 \
    -spacing 1.6 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.2

# Right side
add_stripes \
    -nets {VDD VSS} \
    -layer metal9 \
    -direction vertical \
    -area {68 2.5 74 97.5} \
    -width 2 \
    -spacing 1.6 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.2

# M8 horizontal stripes — variant A
set_db add_stripes_stacked_via_bottom_layer metal8
set_db add_stripes_stacked_via_top_layer metal9

# add_stripes \
#     -nets {VDD VSS} \
#     -layer metal8 \
#     -direction horizontal \
#     -area {1 4.5 74 95.5} \
#     -width 0.8 \
#     -spacing 3.75 \
#     -set_to_set_distance 9.1 \
#     -start_from bottom \
#     -start_offset 1.875
# 
# # M7 vertical stripes — variant A
# set_db add_stripes_stacked_via_bottom_layer metal7
# set_db add_stripes_stacked_via_top_layer metal8
# 
# add_stripes \
#     -nets {VDD VSS} \
#     -layer metal7 \
#     -direction vertical \
#     -area {7.5 4.5 67.5 95.5} \
#     -width 0.8 \
#     -spacing 2.2 \
#     -set_to_set_distance 6 \
#     -start_from left \
#     -start_offset 1.1

# M8 horizontal stripes — variant B
set_db add_stripes_stacked_via_bottom_layer metal8
set_db add_stripes_stacked_via_top_layer metal9

add_stripes \
    -nets {VDD VSS} \
    -layer metal8 \
    -direction horizontal \
    -area {1 4.5 74 95.5} \
    -width 1 \
    -spacing 1.275 \
    -set_to_set_distance 4.55 \
    -start_from bottom \
    -start_offset 0.6375

# M7 vertical stripes — variant B
set_db add_stripes_stacked_via_bottom_layer metal7
set_db add_stripes_stacked_via_top_layer metal8

add_stripes \
    -nets {VDD VSS} \
    -layer metal7 \
    -direction vertical \
    -area {7.5 4.5 67.5 95.5} \
    -width 1 \
    -spacing 1 \
    -set_to_set_distance 4 \
    -start_from left \
    -start_offset 0.5

# Connect standard cell power rails
set_db route_special_via_connect_to_shape {stripe followpin noshape}
set_db route_special_extend_nearest_target true

route_special \
    -connect {core_pin} \
    -nets {VDD VSS} \
    -core_pin_target {stripe} \
    -layer_change_range {metal1 metal7} \
    -crossover_via_layer_range {metal1 metal7} \
    -target_via_layer_range {metal1 metal7} \
    -allow_jogging 1 \
    -allow_layer_change 1

global_net

gui_show
gui_fit


