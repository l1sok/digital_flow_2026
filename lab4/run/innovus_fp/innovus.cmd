#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Mon Nov 23 02:17:41 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.14-s109_1 (64bit) 06/29/2022 09:53 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.14-s109_1 NR220628-1629/21_14-UB (database version 18.20.582) {superthreading v2.17}
#@(#)CDS: AAE 21.14-s031 (64bit) 06/29/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.14-s031_1 () Jun 22 2022 10:32:17 ( )
#@(#)CDS: SYNTECH 21.14-s014_1 () May 29 2022 20:47:50 ( )
#@(#)CDS: CPE v21.14-s062
#@(#)CDS: IQuantus/TQuantus 21.1.1-w001 (64bit) Wed Jun 1 22:42:35 PDT 2022 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.fp.tcl
#@ Begin verbose source (pre): source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.fp.tcl
#@ source $::env(FLOW_DIR)/steps.innovus.tcl
#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/steps.innovus.tcl (pre)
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
    create_route_rule -name CTS_2W2S -width_multiplier "$::env(TOP_CTS_LAYER_name):$::env(BOT_CTS_LAYER_name) 2"  -spacing_multipliproc user_write_lef {top_layer} \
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
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/steps.innovus.tcl
user_init_design
#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/data/statistics_unit/mmmc.view (pre)
set lib_list_typ {}
lappend lib_list_typ  " $::env(PDK_DIR)/IHP_Open_PDK/sg13g2_stdcell/lib/sg13g2_stdcell_typ_1p20V_25C.lib"
create_rc_corner -name typ -temperature {25} -pre_route_res {1} -pre_route_cap {1} -pre_route_clock_res {0} -pre_route_clock_cap {0} -post_route_res {1} -post_route_cap {1} -post_route_cross_cap {1} -post_route_clock_res {0} -post_route_clock_cap {0}
create_library_set -name typ -timing $lib_list_typ
create_opcond -name typ -process {1} -voltage {1.20} -temperature {25}
create_timing_condition -name typ -opcond {typ} -library_sets {typ}
create_delay_corner -name typ -timing_condition {typ} -rc_corner {typ}
create_constraint_mode -name func -sdc_files "$::env(ENV_DESIGN_DIR)/$::env(ENV_DESIGN).sdc"
create_analysis_view -name typ -constraint_mode {func} -delay_corner {typ}
set_analysis_view -setup {typ} -hold {typ}
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/data/statistics_unit/mmmc.view
#@ source $::env(ENV_DESIGN_DIR)/floorplan/statistic_unit_floorplan_4.tcl
#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/data/statistics_unit/floorplan/statistic_unit_floorplan_4.tcl (pre)
create_floorplan -site CoreSite -die_size 200.16 201.18 20.16 20.16 20.16 20.16
set_db assign_pins_edit_in_batch true
edit_pin -fix_overlap 1 -unit micron -spread_direction clockwise -side Top -layer 3 -spread_type start -spacing 0.48 -start 101.0 0.0 -pin clk
edit_pin -fix_overlap 1 -unit micron -spread_direction clockwise -side Bottom -layer 3 -spread_type start -spacing 0.48 -start 99.84 0.0 -pin rst_n
edit_pin -fix_overlap 1 -unit micron -spread_direction clockwise -side Bottom -layer 3 -spread_type start -spacing 0.48 -start 109.92 0.0 -pin clear
edit_pin -fix_overlap 1 -unit micron -spread_direction clockwise -side Bottom -layer 3 -spread_type start -spacing 0.48 -start 89.76 0.0 -pin valid_in
edit_pin -pin_width 0.20 -pin_depth 0.72 -fix_overlap 1 -unit micron -spread_direction clockwise -side Left -layer 3 -spread_type start -spacing 0.42 -start 0.0 93.66 \
    -pin {{data_in[0]} {data_in[1]} {data_in[2]} {data_in[3]} \
          {data_in[4]} {data_in[5]} {data_in[6]} {data_in[7]} \
          {data_in[8]} {data_in[9]} {data_in[10]} {data_in[11]} \
          {data_in[12]} {data_in[13]} {data_in[14]} {data_in[15]} \
          {data_in[16]} {data_in[17]} {data_in[18]} {data_in[19]} \
          {data_in[20]} {data_in[21]} {data_in[22]} {data_in[23]} \
          {data_in[24]} {data_in[25]} {data_in[26]} {data_in[27]} \
          {data_in[28]} {data_in[29]} {data_in[30]} {data_in[31]}}
edit_pin -pin_width 0.20 -pin_depth 0.72 -fix_overlap 1 -unit micron -spread_direction clockwise -side Right -layer 3 -spread_type start -spacing 0.42 -start 200.16 154.56 \
    -pin {{count[0]} {count[1]} {count[2]} {count[3]} \
          {count[4]} {count[5]} {count[6]} {count[7]} \
          {count[8]} {count[9]}}
edit_pin -pin_width 0.20 -pin_depth 0.72 -fix_overlap 1 -unit micron -spread_direction clockwise -side Right -layer 3 -spread_type start -spacing 0.42 -start 200.16 129.78 \
    -pin {{max[0]} {max[1]} {max[2]} {max[3]} \
          {max[4]} {max[5]} {max[6]} {max[7]} \
          {max[8]} {max[9]} {max[10]} {max[11]} \
          {max[12]} {max[13]} {max[14]} {max[15]} \
          {max[16]} {max[17]} {max[18]} {max[19]} \
          {max[20]} {max[21]} {max[22]} {max[23]} \
          {max[24]} {max[25]} {max[26]} {max[27]} \
          {max[28]} {max[29]} {max[30]} {max[31]}}
edit_pin -pin_width 0.20 -pin_depth 0.72 -fix_overlap 1 -unit micron -spread_direction clockwise -side Right -layer 3 -spread_type start -spacing 0.42 -start 200.16 99.96 \
    -pin {{min[0]} {min[1]} {min[2]} {min[3]} \
          {min[4]} {min[5]} {min[6]} {min[7]} \
          {min[8]} {min[9]} {min[10]} {min[11]} \
          {min[12]} {min[13]} {min[14]} {min[15]} \
          {min[16]} {min[17]} {min[18]} {min[19]} \
          {min[20]} {min[21]} {min[22]} {min[23]} \
          {min[24]} {min[25]} {min[26]} {min[27]} \
          {min[28]} {min[29]} {min[30]} {min[31]}}
edit_pin -pin_width 0.20 -pin_depth 0.72 -fix_overlap 1 -unit micron -spread_direction clockwise -side Right -layer 3 \
    -spread_type start -spacing 0.42 -start 200.16 69.72 \
    -pin {{sum[0]} {sum[1]} {sum[2]} {sum[3]} \
          {sum[4]} {sum[5]} {sum[6]} {sum[7]} \
          {sum[8]} {sum[9]} {sum[10]} {sum[11]} \
          {sum[12]} {sum[13]} {sum[14]} {sum[15]} \
          {sum[16]} {sum[17]} {sum[18]} {sum[19]} \
          {sum[20]} {sum[21]} {sum[22]} {sum[23]} \
          {sum[24]} {sum[25]} {sum[26]} {sum[27]} \
          {sum[28]} {sum[29]} {sum[30]} {sum[31]}}
set_db assign_pins_edit_in_batch false
set_db add_rings_target default
set_db add_rings_extend_over_row 0
set_db add_rings_ignore_rows 0
set_db add_rings_avoid_short 0
set_db add_rings_skip_shared_inner_ring none
set_db add_rings_stacked_via_top_layer TopMetal2
set_db add_rings_stacked_via_bottom_layer Metal1
set_db add_rings_via_using_exact_crossover_size 1
set_db add_rings_orthogonal_only true
set_db add_rings_skip_via_on_pin {  standardcell }
set_db add_rings_skip_via_on_wire_shape {  noshape }
add_rings -nets {VDD VSS} -type core_rings -follow core \
    -layer {top TopMetal1 bottom TopMetal1 left TopMetal2 right TopMetal2} \
    -width {top 4 bottom 4 left 4 right 4} \
    -spacing {top 2 bottom 2 left 2 right 2} \
    -offset {top 6 bottom 6 left 6 right 6} \
    -center 0 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid none
set_db route_special_via_connect_to_shape { noshape }
route_special -connect core_pin -layer_change_range { Metal1(1) TopMetal2(7) } \
    -block_pin_target nearest_target \
    -core_pin_target first_after_row_end \
    -allow_jogging 1 \
    -crossover_via_layer_range { Metal1(1) TopMetal2(7) } \
    -nets { VDD VSS } \
    -allow_layer_change 1 \
    -target_via_layer_range { Metal1(1) TopMetal2(7) }
puts "Die:     [get_db current_design .bbox]"
puts "Core:    [get_db current_design .core_bbox]"
puts "Rows:    [llength [get_db rows]]"
puts "I/O pins:[llength [get_db ports]]"
check_drc -check_only special
check_connectivity -nets {VDD VSS} -type special
check_power_vias -nets {VDD VSS} -report ./power_vias_4.rpt
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab4/data/statistics_unit/floorplan/statistic_unit_floorplan_4.tcl
gui_show
gui_fit
#@ End verbose source: /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.fp.tcl
write_floorplan ../../data/statistics_unit/floorplan/statistics_unit_floorplan_4.fp
