#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Mon Nov 23 03:50:51 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v23.10-p003_1 (64bit) 02/01/2024 13:54 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p003_1 NR240109-1512/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p002 (64bit) 02/01/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p003_1 () Dec  5 2023 19:42:23 ( )
#@(#)CDS: SYNTECH 23.10-p002_1 () Nov 29 2023 02:17:21 ( )
#@(#)CDS: CPE v23.10-p004
#@(#)CDS: IQuantus/TQuantus 22.1.1-s215 (64bit) Mon Nov 20 10:05:08 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.debug.tcl
#@ Begin verbose source (pre): source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.debug.tcl
read_db $::env(ENV_DB) 
gui_show
gui_fit
#@ End verbose source: /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.debug.tcl
file mkdir ./db ./reports/ECO
write_db ./db/DB.statistics_unit.pre_eco.enc
report_timing -view typ -late -path_type full_clock -max_paths 1
report_timing -view typ -early -path_type full_clock -max_paths 1
@innovus 1> source /home/e.radionova/Desktop/digital_flow_2026/lab4/flow_scripts/flow.innovus.debug.tcl
@file 1:
@@file 2: read_db $::env(ENV_DB) 
Set Default Input Pin Transition as 0.1 ps.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thru_mt_mode' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thru_mt_mode' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thru_mt_mode' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
Set Default Net Delay as 1000 ps.
Set Default Net Load as 0.5 pF. 
Set Default Input Pin Transition as 0.1 ps.
Set Using Default Delay Limit as 1000.
Applying the recommended capacitance filtering threshold values for 130nm process node: total_c_th=0, relative_c_th=1 and coupling_c_th=0.4.
These values will be used by all post-route extraction engines, including TQuantus, IQuantus and Quantus QRC extraction.
Capacitance filtering mode(extract_rc_cap_filter_mode option of the set_db) is 'relative_and_coupling' for all engines.
The accuracy mode for post_route extract_rc_effort_level low extraction will be set to 'standard'.
Default value for EffortLevel(extract_rc_effort_level option of the set_db) in post_route extraction mode is 'low'.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_separate_device_slew_effect_sensitivities' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_aocv_enable_gba_combine_launch_capture' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thru_mt_mode' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thru_mt_mode' still works but will be obsolete in a future major release. You should remove it from your script before the next major release to avoid errors.
**WARN: (IMPDBTCL-321):The attribute 'timing_enable_backward_compatible_latch_thr
Loading design 'statistics_unit' saved by 'Innovus' '23.10-p003_1' on 'Mon Nov 23 03:44:54 2026'.
Reading typ timing libra
Read 78 
Loading LEF file /home/e.radiono
Loading LEF file /home/e.radionova/Desktop/digital_flow_2026/lab4/run/innovus_impl/db/DB.statistics_un
Set DBUPerIGU to M1 pitch 480.
**WARN: (IMPLF-200):Pin 'A' in macro 'sg13g2_antennanp' has no ANTENNAGATEAREA value defined. The library data is incomplete and some process antenna rules will not be checked correctly.
Type 'man I
Loading view definition file from /home/e.radionova/Desktop/digital_flow_2026/lab4/run/innovus_impl/db/DB.statistics_unit.final.enc/viewDefinition.tcl
% Begin
*** Begin netlist parsing (mem=1603.7M) ***
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_xor2_1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_xnor2_1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_xnor2_1' 
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_tielo' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_tielo' is d
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_tiehi' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_tiehi' is d
Type 'man IMPVL-159' for more det
**WARN: (IMPVL-159):Pin 'VDD' o
Type 'man IMPVL-159' for more detail.
**WAR
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_sighol
Type 'man IMPVL-159' for more detail.
**WARN: (IM
**WARN: (IMPVL-159):Pin 'VDD' of ce
Type 'man IMPVL-159' for more de
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_sdfbbp_1' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detai
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_or4_2' is defined in LEF but not in the timing library.
Type 'man IMPVL-15
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_or4_2' is defined in LEF but not in the timing library.
Type 'man IMPVL-1
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_or4_1' is defined in LEF but not in the timing libra
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_or4_1' is defined in LEF but no
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VDD' of cell 'sg13g2_or3_2' is defined in LEF but not in the timing library.
Type 'man IMPVL-159' for more detail.
**WARN: (IMPVL-159):Pin 'VSS' of cell 'sg13g2_or3_2' is defi
Type 'man IMPVL-159' for more detail.
**WARN: (EMS-27):Message (IMPVL-159) has exceeded the current message display limit of 20.
To increase the message display limit, refer to the product command reference manual.
Created 78 new
Reading netlist ...
Backslashed names will retain backslash and a trailing blank character.
Reading verilogBinary netlist '/home/e.radionova/Desktop/digital_flow_2026/lab4/run/innovus_impl/db/DB.statistics_unit.final.enc/statistic
*** Memory Usage v#2 (Current mem = 1614.672M, initial mem = 807.633M) ***
*** End netlist parsing (cpu=0:00:00.0, real=0:00:00.0, mem=1614.7M) ***
% End Load netlist data ... (date=11/23 03:50:59, total cpu=0:00:00.0, real=0:00:
Set top cell to statistics_unit.
Hooked 78 DB cells to tlib cells.
Starting recursive module instantiation check.
No recursion found.
Building hierarchical netlist for Cell statistics_unit ...
***** UseNewTieNetMode *****.
*** Netlist is
** info: there are 79 modules.
** info: there are 731 stdCell insts.
** info: there are 0 insts with no signal pins.
*** Memory Usage v#2 (Current mem = 1671.145M, initial mem = 807.633M) ***
*info: set bottom ioPad orient R0
Adjust Top
Start create_tracks
Generated pitch 2.52 in TopMetal1 is different from 2.28 defin
Loading preference file /home/e.radionova/Desktop/digital_flow_2026/lab4/run/innovus_impl/db/DB.s
Applying the recommended capacitance filtering threshold values for 130nm process node: total_c_th=0,
These values will be used by 
Capacitance filtering mode(extract_rc_cap_filter_mode option of the set_db) is 'relative_and_coupling' for all engines.
The accuracy mode for post_route extract_rc_effort_level low extr
Default va
Effort level <high> specified for tdg
Slack adjustment of -0 applied o
**WARN: (IMPTCM-77):Option "-drouteStartIteration" for command setNanoRouteMode is obsolete and will be removed in a future release. The obsolete opti
Change 
*Info: initialize multi-corner CTS.
Total n
Total number of sequential cells: 10
Total number of tristate cells: 6
Total number of level shifter ce
Total number of power gating cells: 0
Total number of isolation cells: 0
Total num
Total number of pulse generator cells
Total number of always on buffers: 0
Total number of retention cells: 0
Total number of physical cells: 
List of usable buffers: sg13g2_buf_1 
Total number of usable buffers: 5
List of unusable buffe
Total number of unusable buffers: 0
L
Total number of usable inverters: 5
List of unusable inverters:
Total number of unusable inverters: 0
List of identified usable delay cells:
Total number of identified usable delay cells: 3
List of i
Total number of identified unusable d
get_pins {g8078__7098/A}
reset_parasitics
extract_rc
set eco_start {data_in_ff_reg[0]/CLK}
set eco_end {core_sum_ff_reg[13]/D}
set eco_sink_pin {g8078__7098/A}
set eco_cell sg13g2_buf_4
set eco_tag insert_buf4_01
set eco_report_dir ./reports/ECO.${eco_tag}
file mkdir $eco_report_dir
report_timing \
    -from $eco_start -to $eco_end \
    -view typ -late -path_type full_clock \
    > ${eco_report_dir}/before_setup.rpt
set_db extract_rc_engine post_route
set_db extract_rc_effort_level low
reset_parasitics
extract_rc
report_timing \
    -from $eco_start -to $eco_end \
    -view typ -late -path_type full_clock \
    > ${eco_report_dir}/before_setup.rpt
delete_filler -prefix FILLER
set_db eco_honor_dont_touch true
set_db eco_honor_dont_use true
set_db eco_honor_fixed_status true
set_db eco_honor_fixed_wires true
set_db eco_inherit_net_attribute true
set_db eco_check_logical_equivalence true
set_db eco_refine_place false
set_db eco_update_timing false
set_db eco_prefix ECO
eco_add_repeater \
    -cells sg13g2_buf_4 \
    -pins {g8078__7098/A}
select_obj [get_db insts FE_ECOC0_FE_DBTN2_n_3]
gui_zoom -selected
place_detail -eco true
check_place
route_eco
add_fillers \
    -base_cells $::env(ENV_FILLER_CELLS) \
    -prefix FILLER
check_place
check_connectivity -type all \
    -out_file ${eco_report_dir}/connectivity.rpt
check_drc -check_only all \
    -out_file ${eco_report_dir}/drc.rpt
reset_parasitics
extract_rc
time_design -post_route -report_only -expanded_views \
    -report_dir $eco_report_dir \
    -report_prefix setup
time_design -post_route -report_only -expanded_views -hold \
    -report_dir $eco_report_dir \
    -report_prefix hold
report_timing \
    -from $eco_start -to $eco_end \
    -view typ -late -path_type full_clock \
    > ${eco_report_dir}/after_setup.rpt
set_db eco_refine_place true
set_db eco_update_timing true
write_db ./db/DB.statistics_unit.ECO.insert_buf4_01.enc
set_layer_preference M2ContPin -is_visible 1
set_layer_preference M2ContRB -is_visible 1
set_layer_preference M2ContVio -is_visible 1
set_layer_preference M2ContEOL -is_visible 1
file exists ./db/DB.statistics_unit.ECO.insert_buf4_01.enc
set eco_tag delete_buf4_01
set eco_report_dir ./reports/ECO.${eco_tag}
file mkdir $eco_report_dir
delete_filler -prefix FILLER
eco_delete_repeater \
    -insts FE_ECOC0_FE_DBTN2_n_3
place_detail -eco true
check_place
route_eco
add_fillers \
    -base_cells $::env(ENV_FILLER_CELLS) \
    -prefix FILLER
check_place
check_connectivity -type all \
    -out_file ${eco_report_dir}/connectivity.rpt
check_drc -check_only all \
    -out_file ${eco_report_dir}/drc.rpt
reset_parasitics
extract_rc
time_design -post_route -report_only -expanded_views \
    -report_dir $eco_report_dir \
    -report_prefix setup
time_design -post_route -report_only -expanded_views -hold \
    -report_dir $eco_report_dir \
    -report_prefix hold
report_timing \
    -from $eco_start -to $eco_end \
    -view typ -late -path_type full_clock \
    > ${eco_report_dir}/after_delete_setup.rpt
write_db ./db/DB.statistics_unit.ECO.delete_buf4_01.enc
write_db ./db/DB.statistics_unit.ECO.delete_buf4_01.enc
exit
