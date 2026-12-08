#  ___       _ _   
# |_ _|_ __ (_) |_ 
#  | || '_ \| | __|
#  | || | | | | |_ 
# |___|_| |_|_|\__|

source $::env(FLOW_DIR)/steps.innovus.tcl

user_init_design
# user_read_floorplan
global_net

source $::env(ENV_DESIGN_DIR)/floorplan/statistic_unit_floorplan_4.tcl

gui_show
gui_fit


