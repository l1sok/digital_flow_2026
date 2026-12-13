#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Sun Dec 13 22:50:24 2026                
#                                                     
#######################################################

#@(#)CDS: Voltus IC Power Integrity Solution v23.10-p001_1 (64bit) 11/29/2023 19:09 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p001_1 NR231114-2051/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p001 (64bit) 11/29/2023 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p002_1 () Nov 19 2023 21:41:46 ( )
#@(#)CDS: SYNTECH 23.10-p001_1 () Nov 17 2023 11:21:41 ( )
#@(#)CDS: CPE v23.10-p002

#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.voltus.pgv.tcl (pre)
set LEF_FILES [regexp -all -inline {\S+} $::env(VOLTUS_LEF_FILES)]
set QRC_TECH_FILE $::env(VOLTUS_QRC_TECH_FILE)
set VOLTAGE $::env(VOLTUS_VOLTAGE)
set POWER_PIN $::env(VOLTUS_POWER_PIN)
set GROUND_PIN $::env(VOLTUS_GROUND_PIN)
set PGV_DIR $::env(VOLTUS_PGV_DIR)
set REPORT_DIR $::env(VOLTUS_PGV_REPORT_DIR)
file mkdir $PGV_DIR $REPORT_DIR
read_physical -lef $LEF_FILES
set PGV_OPTIONS {}
if {$::env(VOLTUS_FILLER_CELLS) ne ""} {
lappend PGV_OPTIONS -filler_cells $::env(VOLTUS_FILLER_CELLS)
}
if {$::env(VOLTUS_DECAP_CELLS) ne ""} {...}
if {$::env(VOLTUS_LEF_LAYER_MAP) ne ""} {
lappend PGV_OPTIONS -lef_layer_map $::env(VOLTUS_LEF_LAYER_MAP)
}
set_pg_library_mode \
    -cell_type techonly \
    -power_pins [list $POWER_PIN $VOLTAGE] \
    -ground_pins $GROUND_PIN \
    -extraction_tech_file $QRC_TECH_FILE \
    {*}$PGV_OPTIONS
write_pg_library -out_dir $PGV_DIR
check_pg_library \
    -summary \
    -report \
    -out_dir $REPORT_DIR \
    $PGV_DIR/techonly.cl
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.voltus.pgv.tcl
make voltus.static
exit
