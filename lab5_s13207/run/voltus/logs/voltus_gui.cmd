#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Sun Dec 13 22:59:35 2026                
#                                                     
#######################################################

#@(#)CDS: Voltus IC Power Integrity Solution v23.10-p001_1 (64bit) 11/29/2023 19:09 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p001_1 NR231114-2051/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p001 (64bit) 11/29/2023 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p002_1 () Nov 19 2023 21:41:46 ( )
#@(#)CDS: SYNTECH 23.10-p001_1 () Nov 17 2023 11:21:41 ( )
#@(#)CDS: CPE v23.10-p002

#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.voltus.gui.tcl (pre)
set DESIGN_DB $::env(VOLTUS_DESIGN_DB)
set POWER_DB $::env(VOLTUS_GUI_POWER_DB)
set RAIL_STATE $::env(VOLTUS_GUI_RAIL_STATE)
set PLOT $::env(VOLTUS_GUI_PLOT)
if {$RAIL_STATE eq ""} {...}
read_db -physical_data $DESIGN_DB
gui_show
read_power_rail_results \
    -power_db $POWER_DB \
    -rail_directory $RAIL_STATE
gui_set_power_rail_display -plot $PLOT
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.voltus.gui.tcl
read_power_rail_results \
    -power_db $::env(PWD)/run/voltus.dynamic/out/dynamic_power/dynamic_power.db \
    -rail_directory $::env(PWD)/run/voltus.dynamic/reports/dynamic_rail/CORE_125C_dynamic_1
gui_set_power_rail_display -plot ir
read_power_rail_results \
    -power_db /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power/dynamic_power.db \
    -rail_directory /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/reports/dynamic_rail/CORE_125C_dynamic_1
gui_set_power_rail_display -plot ir
reset_servers
