#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Sun Dec 13 22:55:56 2026                
#                                                     
#######################################################

#@(#)CDS: Voltus IC Power Integrity Solution v23.10-p001_1 (64bit) 11/29/2023 19:09 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p001_1 NR231114-2051/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p001 (64bit) 11/29/2023 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p002_1 () Nov 19 2023 21:41:46 ( )
#@(#)CDS: SYNTECH 23.10-p001_1 () Nov 17 2023 11:21:41 ( )
#@(#)CDS: CPE v23.10-p002

#@ Begin verbose source /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/flow_scripts/flow.voltus.dynamic.tcl (pre)
set DESIGN_DB $::env(VOLTUS_DESIGN_DB)
set SPEF_FILE $::env(VOLTUS_SPEF_FILE)
set ANALYSIS_VIEW $::env(VOLTUS_ANALYSIS_VIEW)
set RC_CORNER $::env(VOLTUS_RC_CORNER)
set VOLTAGE $::env(VOLTUS_VOLTAGE)
set IR_DROP_FRACTION $::env(VOLTUS_IR_DROP_FRACTION)
set TEMPERATURE $::env(VOLTUS_TEMPERATURE)
set POWER_NET $::env(VOLTUS_POWER_NET)
set GROUND_NET $::env(VOLTUS_GROUND_NET)
set PGV_FILE $::env(VOLTUS_PGV_LIBRARY)
set VDD_PAD_FILE $::env(VOLTUS_VDD_PAD_FILE)
set VSS_PAD_FILE $::env(VOLTUS_VSS_PAD_FILE)
set INPUT_ACTIVITY $::env(VOLTUS_INPUT_ACTIVITY)
set ACTIVITY_PERIOD $::env(VOLTUS_ACTIVITY_PERIOD)
set CLOCK_GATE_RATIO $::env(VOLTUS_CLOCK_GATE_RATIO)
set TIME_RESOLUTION $::env(VOLTUS_TIME_RESOLUTION)
set POWER_DIR $::env(VOLTUS_DYNAMIC_POWER_DIR)
set RAIL_DIR $::env(VOLTUS_DYNAMIC_RAIL_DIR)
if {$ANALYSIS_VIEW eq "" || $RC_CORNER eq ""} {...}
file mkdir $POWER_DIR $RAIL_DIR
read_db -physical_data $DESIGN_DB
read_spef \
    -rc_corner $RC_CORNER \
    -decoupled \
    $SPEF_FILE
set_power_rail $POWER_NET -power -voltage $VOLTAGE -force
set_power_rail $GROUND_NET -ground
set_db power_view $ANALYSIS_VIEW
set_db power_method dynamic_vectorless
set_db power_disable_static false
set_db power_write_static_currents true
set_db power_write_db true
set_db power_db_name dynamic_power.db
set_db power_grid_libraries [list $PGV_FILE]
set_power_output_dir $POWER_DIR
set_default_switching_activity -reset
set_switching_activity -reset
set_default_switching_activity \
    -input_activity $INPUT_ACTIVITY \
    -period $ACTIVITY_PERIOD \
    -clock_gates_output_ratio $CLOCK_GATE_RATIO
set_switching_activity -input_port rst_n -activity 0.0 -duty 1.0
propagate_activity
set_dynamic_power_simulation -reset
set_dynamic_power_simulation -resolution $TIME_RESOLUTION
report_power -out_file dynamic.rpt
set_rail_analysis_config \
    -method dynamic \
    -accuracy xd \
    -analysis_view $ANALYSIS_VIEW \
    -temperature $TEMPERATURE \
    -power_grid_libraries [list $PGV_FILE] \
    -save_voltage_waveforms true \
    -write_movies false
set_pg_nets -net $POWER_NET -voltage $VOLTAGE
set_pg_nets -net $GROUND_NET -voltage 0.0
set_rail_analysis_domain \
    -domain_name CORE \
    -power_nets $POWER_NET \
    -ground_nets $GROUND_NET \
    -threshold $IR_DROP_FRACTION
set_power_pads -reset
set_power_pads \
    -net $POWER_NET \
    -format xy \
    -file $VDD_PAD_FILE
set_power_pads \
    -net $GROUND_NET \
    -format xy \
    -file $VSS_PAD_FILE
set_power_data -reset
set_power_data \
    -format current [list \
        $POWER_DIR/dynamic_${POWER_NET}.ptiavg \
        $POWER_DIR/dynamic_${GROUND_NET}.ptiavg \
    ]
report_rail \
    -output_dir $RAIL_DIR \
    -type domain \
    CORE
exit
