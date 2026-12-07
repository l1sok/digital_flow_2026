#  ___       _ _   
# |_ _|_ __ (_) |_ 
#  | || '_ \| | __|
#  | || | | | | |_ 
# |___|_| |_|_|\__|

source $::env(FLOW_DIR)/steps.innovus.tcl

set_db design_bottom_routing_layer M2
# Каталоги результатов
file mkdir ./db ./reports ./out

# Загрузка проекта и floorplan
user_init_design
user_read_floorplan

# Проверка настроек анализа и check_timing
check_timing
report_clocks -description

puts "Setup:"
puts [get_db [get_db analysis_views -if {.is_setup}] .name]

puts "Hold:"
puts [get_db [get_db analysis_views -if {.is_hold}] .name]

# gui_show
# gui_fit
# 
# suspend

# Placement, отчёты и сохранение базы
user_preplace
user_place
global_net

# CTS с предоставленными настройками, отчёты и сохранение базы
user_clock_tree_synthesis

# Routing, вставка fillers, обновление RC, итоговые проверки и сохранение базы
user_route
user_extract_rc
user_sta
check_place

file mkdir ./reports/final

check_connectivity -type all \
    -out_file ./reports/final/connectivity.rpt

check_drc -check_only all \
    -out_file ./reports/final/drc.rpt

# Экспорт LEF, GDS, Liberty, SPEF, netlist и SDF

# LEF — физический абстракт
user_write_lef TopMetal2

# GDS — геометрия топологии
user_write_gds

# Liberty — временная модель, setup/hold view typ
user_write_lib {typ} {typ}

# SPEF — паразитные сопротивления и ёмкости
user_write_spef

# Verilog — итоговый netlist
user_write_netlist

# SDF — задержки
user_write_sdf typ

gui_show
gui_fit


