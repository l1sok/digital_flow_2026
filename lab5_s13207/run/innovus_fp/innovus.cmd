#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sun Dec 13 17:59:45 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v23.10-p003_1 (64bit) 02/01/2024 13:54 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p003_1 NR240109-1512/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p002 (64bit) 02/01/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p003_1 () Dec  5 2023 19:42:23 ( )
#@(#)CDS: SYNTECH 23.10-p002_1 () Nov 29 2023 02:17:21 ( )
#@(#)CDS: CPE v23.10-p004
#@(#)CDS: IQuantus/TQuantus 22.1.1-s215 (64bit) Mon Nov 20 10:05:08 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.innovus.fp.tcl
#@ Begin verbose source (pre): source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.innovus.fp.tcl
#@ source $::env(FLOW_DIR)/steps.innovus.tcl
#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/steps.innovus.tcl (pre)
proc user_clock_tree_synthesis {args} \
{
    
    #   ____ _            _       _                                    _   _               _     
    #  / ___| | ___   ___| | __  | |_ _ __ ___  ___    ___ _   _ _ __ | |_| |__   ___  ___(_)___ 
    # | |   | |/ _ \ / __| |/ /  | __| '__/ _ \/ _ \  / __| | | | '_ \| __| '_ \ / _ \/ __| / __|
    # | |___| | (_) | (__|   <   | |_| | |  __/  __/  \__ \ |_| | | | | |_| | | |  __/\__ \ \__ \
    #  \____|_|\___/ \___|_|\_\   \__|_|  \___|\___|  |___/\__, |_| |_|\__|_| |_|\___||___/_|___/
    #                                                      |___/     

    puts "\033\]2;[file tail $::env(PWD)] - [get_db current_design .name] \
        - [set STAGE "Clock_tree_synthesis"] [clock format [clock seconds] -format "%R     %d / %m / %C%y"]\a"
    # ------------------
    # CTS options
    # ------------------

    # NDR for clock routing
    create_route_rule -name CTS_2W2S -width_multiplier "$::env(TOP_CTS_LAYER_name):$::env(BOT_CTS_LAYER_name) 2"  -spacing_multiplier "$::env(TOP_CTS_LAYER_name):$::env(BOT_CTS_LAYER_name) 2"
    create_route_type -name CTS_RULE   -bottom_preferred_layer $::env(BOT_CTS_LAYER_num) -top_preferred_layer $::env(TOP_CTS_LAYER_num) -route_rule CTS_2W2S

    # Use specified route rules for clock nets
    set_db cts_route_type_leaf   CTS_RULE
    set_db cts_route_type_trunk  CTS_RULE
    set_db cts_route_type_top    CTS_RULE

    create_clock_tree_spec -out_file ccopt_default.spec
    source ccopt_default.spec  
    clock_opt_design 
    # ccopt_design
    # ------------------
    # reports
    # ------------------
    time_design -post_cts -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} 
    time_design -post_cts -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} -hold

    user_reports

    # write db 
    write_db ./db/DB.$::env(ENV_DESIGN).${STAGE}.enc

}    
proc user_write_lef {top_layer} \
{
    write_lef_abstract -stripe_pins -top_layer $top_layer -no_cut_obs ./out/[get_db current_design .name].lef
}
proc user_route {args} \
{

    #  ____             _       
    # |  _ \ ___  _   _| |_ ___ 
    # | |_) / _ \| | | | __/ _ \
    # |  _ < (_) | |_| | ||  __/
    # |_| \_\___/ \__,_|\__\___|

    puts "\033\]2;[file tail $::env(PWD)] - [get_db current_design .name] \
        - [set STAGE "Route"] [clock format [clock seconds] -format "%R     %d / %m / %C%y"]\a"


    route_design -global_detail
    add_fillers -base_cells $::env(ENV_FILLER_CELLS) -prefix FILLER 

    # ------------------
    # reports
    # ------------------
    time_design -post_route -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} 
    time_design -post_route -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} -hold

    user_reports

    # write db 
    write_db ./db/DB.$::env(ENV_DESIGN).${STAGE}.enc

        
}
proc user_write_spef {args} \
{
    all_rc_corners -active
    write_parasitics -spef_file ./out/[get_db current_design .name].typ.spef.gz -rc_corner typ
}
proc user_write_gds {args} \
{
    write_stream ./out/[get_db current_design .name].gds -lib_name DesignLib -unit 1000 -mode ALL
}
proc user_init_design {} \
{
 
    # ------------------
    # Init design
    # ------------------
    if {[info exists ::env(TECH_SIZE)] && $::env(TECH_SIZE) ne ""} {
        set_db design_process_node $::env(TECH_SIZE)
    }

    set_db init_netlist_files  $::env(ENV_NETLIST)
    set_db init_lef_files      $::env(ENV_LEF_FILES)
    set_db init_power_nets     $::env(ENV_POWER_NETS)
    set_db init_ground_nets    $::env(ENV_GROUND_NETS)
    set_db init_mmmc_files     $::env(ENV_MMMC)

    read_mmmc     $::env(ENV_MMMC)
    read_physical -lef $::env(ENV_LEF_FILES)

    read_netlist  $::env(ENV_NETLIST) -top $::env(ENV_DESIGN)
    init_design


}
proc global_net {} \
{
    connect_global_net VDD -type pg_pin -pin_base_name VDD -inst_base_name *
    connect_global_net VSS -type pg_pin -pin_base_name VSS -inst_base_name *
}
proc user_read_floorplan {} {
    # ----------------------------------------------------------
    # Floorplan file Ã¡Ã¥Ã°Â¸Ã¬ Ã¨Ã§ ENV_FLOORPLAN_FILE (Ã±Ã¬. Makefile)
    # ENV_INNOVUS_FP Â Ã½Ã²Ã® Ã¨Ã¬Ã¿ Ã§Ã Ã¯Ã³Ã±ÃªÃ Ã¥Ã¬Ã®Ã© Ã³Ã²Ã¨Ã«Ã¨Ã²Ã», ÃÃ Ã´Ã Ã©Ã« floorplan
    # ----------------------------------------------------------
    set fp_file ""

    if {[info exists ::env(ENV_FLOORPLAN_FILE)] && $::env(ENV_FLOORPLAN_FILE) ne ""} {
        set fp_file $::env(ENV_FLOORPLAN_FILE)
    }

    if {$fp_file eq ""} {
        puts "WARN: ENV_FLOORPLAN_FILE is not set, skip read_floorplan"
        return
    }

    if {![file exists $fp_file]} {
        puts "WARN: floorplan file not found: $fp_file"
        return
    }

    # ÃÃ¨Ã²Ã Ã¥Ã¬ floorplan
    read_floorplan $fp_file

    # ÃÃ®Ã¯Ã¨Ã°Ã³Ã¥Ã¬ Ã¨Ã±ÃµÃ®Ã¤Ã­Ã»Ã© .fp Ã¨ Ã¥Ã£Ã® .spr (Ã¥Ã±Ã«Ã¨ Ã¥Ã±Ã²Ã¼) Ã¢ ./in
    if {![file exists ./in]} {
        file mkdir ./in
    }

    file copy -force $fp_file ./in
    puts "INFO: copied floorplan  -> ./in/[file tail $fp_file]"

    set spr_file "${fp_file}.spr"
    if {[file exists $spr_file]} {
        file copy -force $spr_file ./in
        puts "INFO: copied floorplan  -> ./in/[file tail $spr_file]"
    }
}
proc user_preplace {args} \
{
    
    #                       _                
    #  _ __  _ __ ___ _ __ | | __ _  ___ ___ 
    # | '_ \| '__/ _ \ '_ \| |/ _` |/ __/ _ \
    # | |_) | | |  __/ |_) | | (_| | (_|  __/
    # | .__/|_|  \___| .__/|_|\__,_|\___\___|
    # |_|            |_|  

    puts "\033\]2;[file tail $::env(PWD)] - [get_db current_design .name] \
        - [set STAGE "prePlace"] [clock format [clock seconds] -format "%R     %d / %m / %C%y"]\a"
        
    delete_buffer_trees

    # ------------------
    # reports
    # ------------------
    time_design -pre_place -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} 
    time_design -pre_place -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} -hold

    user_reports

    # write db 
    write_db ./db/DB.$::env(ENV_DESIGN).${STAGE}.enc




}
proc user_extract_rc {args} \
{
   
    #            _                  _   ____   ____ 
    #   _____  _| |_ _ __ __ _  ___| |_|  _ \ / ___|
    #  / _ \ \/ / __| '__/ _` |/ __| __| |_) | |    
    # |  __/>  <| |_| | | (_| | (__| |_|  _ <| |___ 
    #  \___/_/\_\\__|_|  \__,_|\___|\__|_| \_\\____|

    puts "\033\]2;[file tail $::env(PWD)] - [get_db current_design .name] \
        - [set STAGE "extract_rc"] [clock format [clock seconds] -format "%R     %d / %m / %C%y"]\a"
                  
    reset_parasitics
    extract_rc
}
proc user_sta {args} \
{
    time_design -post_route -report_only -expanded_views -report_dir ./reports/sta -report_prefix sta 
    time_design -post_route -report_only -expanded_views -report_dir ./reports/sta -report_prefix sta -hold
}
proc user_write_netlist {args} \
{
    write_netlist ./out/[get_db current_design .name].v
    # write_netlist ./out/[get_db current_design .name]_flat.v -flat -line_length 10000

}
proc user_write_sdf {sdf_view} \
{
    
    write_sdf ./out/[get_db current_design .name].sdf -target_application verilog -precision 4 \
        -view "${sdf_view}"
}
proc user_write_lib {setup_views hold_views } \
{

    set_analysis_view -setup $setup_views -hold $hold_views

    set list [concat $setup_views $hold_views]

    foreach view $list {
    write_timing_model \
        -view $view \
        -blackbox_2d -force -include_power_ground \
        -lib_name [get_db current_design .name]_${view} -cell_name [get_db current_design .name] \
        ./out/[get_db current_design .name]_${view}.lib
    }
    
}
proc user_write_def {args} \
{
    write_def ./out/[get_db current_design .name].def.gz -floorplan -netlist -routing -routing_to_specialnet -scan_chain 
}
proc user_reports {} {
    upvar 1 STAGE STAGE
    mkdir -p ./reports/R.${STAGE}
    check_timing -verbose > ./reports/R.${STAGE}/checkTiming.rpt
    check_netlist -out_file ./reports/R.${STAGE}/checkNetlist.rpt
    report_area > ./reports/R.${STAGE}/report_area.rpt
    report_power -out_file ./reports/R.${STAGE}/report_power.rep
    user_report_Screenshot      
    puts "${STAGE} [clock format [clock seconds] -format "%R     %d / %m / %C%y"]" >> ./reports/time_log.rep
}
proc user_report_Screenshot {} {
        upvar 1 STAGE STAGE
        set_layer_preference node_layer -is_visible 1
        set_layer_preference node_net -is_visible 1
        set_layer_preference phyCell -is_visible 1
        gui_set_draw_view place
        gui_show
        gui_fit
        write_to_gif ./reports/R.${STAGE}/R.${STAGE}_Screenshot_place_mode.gif
        delete_drc_markers
        set_layer_preference node_net -is_visible 0
        set_layer_preference clock -is_visible 1
        write_to_gif ./reports/R.${STAGE}/R.${STAGE}_Screenshot_clock_mode.gif

        set_layer_preference node_layer -is_visible 0
        write_to_gif ./reports/R.${STAGE}/R.${STAGE}_Screenshot_cells_mode.gif

        set_layer_preference node_layer -is_visible 1
        set_layer_preference node_cell -is_visible 0
        set_layer_preference node_net -is_visible 1
        gui_hide

    }
proc user_place {args} \
{


    #        _                
    #  _ __ | | __ _  ___ ___ 
    # | '_ \| |/ _` |/ __/ _ \
    # | |_) | | (_| | (_|  __/
    # | .__/|_|\__,_|\___\___|
    # |_| 
        
    puts "\033\]2;[file tail $::env(PWD)] - [get_db current_design .name] \
        - [set STAGE "place"] [clock format [clock seconds] -format "%R     %d / %m / %C%y"]\a"

    place_opt_design

    # ------------------
    # reports
    # ------------------
    time_design -pre_cts -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} 
    time_design -pre_cts -report_only -expanded_views -report_dir ./reports/R.${STAGE} -report_prefix R.${STAGE} -hold

    user_reports

    # write db 
    write_db ./db/DB.$::env(ENV_DESIGN).${STAGE}.enc

}
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/steps.innovus.tcl
user_init_design
#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/data/s13207/mmmc_45Gate.view (pre)
set lib_list_typ {}
lappend lib_list_typ  " $::env(PDK_DIR)/NanGate45/lib/NangateOpenCellLibrary_typical.lib"
create_rc_corner -name typ -temperature {25} -pre_route_res {1} -pre_route_cap {1} -pre_route_clock_res {0} -pre_route_clock_cap {0} -post_route_res {1} -post_route_cap {1} -post_route_cross_cap {1} -post_route_clock_res {0} -post_route_clock_cap {0}
create_library_set -name typ -timing $lib_list_typ
create_opcond -name typ -process {1} -voltage {1.20} -temperature {25}
create_timing_condition -name typ -opcond {typ} -library_sets {typ}
create_delay_corner -name typ -timing_condition {typ} -rc_corner {typ}
create_constraint_mode -name func -sdc_files "$::env(ENV_DESIGN_DIR)/$::env(ENV_DESIGN).sdc"
create_analysis_view -name typ -constraint_mode {func} -delay_corner {typ}
set_analysis_view -setup {typ} -hold {typ}
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/data/s13207/mmmc_45Gate.view
create_floorplan \
    -site FreePDK45_38x28_10R_NP_162NW_34O \
    -die_size {75 100 7.5 4.5 7.5 4.5}
global_net
gui_show
gui_fit
#@ End verbose source: /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.innovus.fp.tcl
set input_pins [get_db ports .name -if {.direction == in}]
set output_pins [get_db ports .name -if {.direction == out}]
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
gui_pan 4.39900 53.17250
gui_pan -7.16350 88.65450
gui_pan -5.79600 20.26850
set_db add_stripes_allow_non_preferred_dir true
set_db add_stripes_offset_from_core false
set_db add_stripes_allow_non_preferred_dir stripe
add_stripes \
    -nets {VSS VDD} \
    -layer metal9 \
    -direction vertical \
    -area {1 2.5 7 97.5} \
    -width 2 \
    -spacing 1 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.5
add_stripes \
    -nets {VDD VSS} \
    -layer metal9 \
    -direction vertical \
    -area {68 2.5 74 97.5} \
    -width 2 \
    -spacing 1 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.5
gui_select -point {2.28400 50.96400}
delete_selected_from_floorplan
gui_select -point {5.14400 49.21600}
delete_selected_from_floorplan
gui_select -point {71.08650 32.37300}
delete_selected_from_floorplan
gui_select -point {70.76900 31.89650}
delete_selected_from_floorplan
gui_select -point {69.49750 30.46650}
delete_selected_from_floorplan
gui_select -point {73.78800 26.01700}
gui_select -point {72.67550 23.79250}
delete_selected_from_floorplan
add_stripes \
    -nets {VSS VDD} \
    -layer metal9 \
    -direction vertical \
    -area {1 2.5 7 97.5} \
    -width 2 \
    -spacing 1 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.5
add_stripes \
    -nets {VDD VSS} \
    -layer metal9 \
    -direction vertical \
    -area {68 2.5 74 97.5} \
    -width 2 \
    -spacing 1 \
    -number_of_sets 1 \
    -start_from left \
    -start_offset 0.5
gui_select -point {2.44300 16.00650}
delete_selected_from_floorplan
gui_select -point {5.14400 11.08100}
delete_selected_from_floorplan
gui_select -point {71.08650 13.94100}
delete_selected_from_floorplan
gui_select -point {72.99350 12.67000}
delete_selected_from_floorplan
gui_select -point {69.65650 13.14650}
delete_selected_from_floorplan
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
check_drc
gui_pan 5.08450 32.47250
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
set_db add_stripes_stacked_via_bottom_layer metal8
set_db add_stripes_stacked_via_top_layer metal9
add_stripes \
    -nets {VDD VSS} \
    -layer metal8 \
    -direction horizontal \
    -area {1 4.5 74 95.5} \
    -width 0.8 \
    -spacing 3.75 \
    -set_to_set_distance 9.1 \
    -start_from bottom \
    -start_offset 1.875
set_db add_stripes_stacked_via_bottom_layer metal7
set_db add_stripes_stacked_via_top_layer metal8
add_stripes \
    -nets {VDD VSS} \
    -layer metal7 \
    -direction vertical \
    -area {7.5 4.5 67.5 95.5} \
    -width 0.8 \
    -spacing 2.2 \
    -set_to_set_distance 6 \
    -start_from left \
    -start_offset 1.1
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
check_drc
write_floorplan $::env(ENV_DESIGN_DIR)/floorplan/s13207_A.fp
exit
