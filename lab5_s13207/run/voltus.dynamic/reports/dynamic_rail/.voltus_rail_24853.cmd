# Voltus_rail Command File

#Result directory
setvar output_directory_name /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/reports/dynamic_rail

#Distributed processing setting
setvar max_cpu 1
setvar nga_enabled true
nga_dp_hosts max_cpu=1 mode=local time_out=3600

#Layout Files
layout_file /tmp/ssv_tmpdir_24853_cvWILr/eps_out_24853.def.gz

#Cell Library
cell_library /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.pgv/out/pgv/tech_pgv/techonly.cl
setvar tesla_accuracy_mode xd
use_cell_view type standard fast
use_cell_view type macro fast
use_cell_view type io fast
use_cell_view type powergate fast
setvar unified_power_switch_flow true
setvar power_up_fast_mode true
setvar report_msmv_format true
setvar compress_powergrid_database false
setvar hierarchy_char /
setvar use_cell_id true
nga_setvar nga_enable_new_transient_analysis true
setvar enable_smx true
setvar ignore_shorts true
setvar enable_manufacturing_effects false
setvar cluster_via1_ports true
setvar ignore_fillers true
setvar ignore_fillers_with_cap true
nga_setvar nga_limit_number_of_steps true
setvar em_redundancy_via_current_threshold 0.0
setvar temperature 125
watch waveform ir *
setvar gif_zoom_topcell_diearea false
setvar keep_log false
setvar enable_report_db true
setvar eiv_report_auto true
nga_setvar nga_current_redistribution true
setvar mge_load_static_pti false
nga_setvar nga_protect_rail_simulation_time false
layout_file -lef /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/innovus_impl/db/DB.s13207.Route.enc/libs/lef/NangateOpenCellLibrary.tech.lef
layout_file -lef /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/innovus_impl/db/DB.s13207.Route.enc/libs/lef/NangateOpenCellLibrary.macro.mod.lef
net_voltage VDD 1.1 
power_pin_supply_tolerance 0.77 1.43 net=VDD
net_voltage VSS 0 
power_pin_supply_tolerance 0 0.3 net=VSS
power_domain CORE pwrnet="VDD" gndnet="VSS"
current_data_file /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power/dynamic_VDD.ptiavg
current_data_file /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power/dynamic_VSS.ptiavg
power_pin VSS file=/home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/data/s13207/VSS.pp
power_pin VDD file=/home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/data/s13207/VDD.pp
analyze CORE 1.1 dynamic 0.02 ir tc iv vc dd pi pv
