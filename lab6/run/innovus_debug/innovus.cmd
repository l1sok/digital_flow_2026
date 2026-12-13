#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Sun Dec 13 15:18:35 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v23.10-p003_1 (64bit) 02/01/2024 13:54 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p003_1 NR240109-1512/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p002 (64bit) 02/01/2024 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p003_1 () Dec  5 2023 19:42:23 ( )
#@(#)CDS: SYNTECH 23.10-p002_1 () Nov 29 2023 02:17:21 ( )
#@(#)CDS: CPE v23.10-p004
#@(#)CDS: IQuantus/TQuantus 22.1.1-s215 (64bit) Mon Nov 20 10:05:08 PST 2023 (Linux 3.10.0-693.el7.x86_64)

#@ source /home/e.radionova/Desktop/digital_flow_2026/lab6/flow_scripts/flow.innovus.debug.tcl
#@ Begin verbose source (pre): source /home/e.radionova/Desktop/digital_flow_2026/lab6/flow_scripts/flow.innovus.debug.tcl
read_db $::env(ENV_DB)
read_spef -rc_corner typ -decoupled \
    $::env(VOLTUS_SPEF_FILE)
#@ End verbose source /home/e.radionova/Desktop/digital_flow_2026/lab6/flow_scripts/flow.innovus.debug.tcl
exit
