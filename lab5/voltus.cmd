#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Tue Dec  8 19:27:40 2026                
#                                                     
#######################################################

#@(#)CDS: Voltus IC Power Integrity Solution v23.10-p001_1 (64bit) 11/29/2023 19:09 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.10-p001_1 NR231114-2051/23_10-UB (database version 18.20.618) {superthreading v2.20}
#@(#)CDS: AAE 23.10-p001 (64bit) 11/29/2023 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.10-p002_1 () Nov 19 2023 21:41:46 ( )
#@(#)CDS: SYNTECH 23.10-p001_1 () Nov 17 2023 11:21:41 ( )
#@(#)CDS: CPE v23.10-p002

cd ~/Desktop/digital_flow_2026/lab5
module load cadence/SSV/23.10.000
gui_show
read_db -physical_data /home/e.radionova/Desktop/digital_flow_2026/lab5/run/innovus_impl/db/DB.statistics_unit.Route.enc
set_layer_preference node_layer -is_visible 0
set_layer_preference node_layer -is_visible 1
set_layer_preference node_floorplan -is_visible 1
set_layer_preference node_floorplan -is_visible 0
set_layer_preference node_power -is_visible 0
set_layer_preference node_layer -is_visible 0
set_layer_preference node_layer -is_visible 1
set_layer_preference node_power -is_visible 1
set_layer_preference node_power -is_visible 0
set_layer_preference node_power -is_visible 1
set_layer_preference metalFill -is_visible 1
set_layer_preference metalFill -is_visible 0
set_layer_preference net -is_visible 1
set_layer_preference net -is_visible 0
set_layer_preference net -is_visible 1
set_layer_preference net -is_visible 0
gui_set_power_rail_display -plot ir
set_layer_preference powerNet -color {#0000FF #0010DE #0020BD #00319C #00417B #00525A #006239 #007318 #088300 #299400 #4AA400 #6AB400 #8BC500 #ACD500 #CDE600 #EEF600 #FFF900 #FFED00 #FFE200 #FFD600 #FFCB00 #FFBF00 #FFB400 #FFA800 #FF9500 #FF8000 #FF6A00 #FF5500 #FF4000 #FF2A00 #FF1500 #FF0000}
set_layer_preference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_layer_preference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
read_power_rail_results \
    -power_db /home/e.radionova/Desktop/digital_flow_2026/lab5/run/voltus.static/out/static_power/static_power.db \
    -rail_directory /home/e.radionova/Desktop/digital_flow_2026/lab5/run/voltus.static/reports/static_rail/CORE_125C_avg_1
gui_set_power_rail_display -plot ir
gui_pan 39.91700 89.19050
gui_pan 14.11350 -3.31600
gui_select -point {157.29750 88.76050}
gui_pan -92.71450 -31.61500
exit
