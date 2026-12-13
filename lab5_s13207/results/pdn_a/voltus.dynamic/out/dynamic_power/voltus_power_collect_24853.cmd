set_message -limit 20 
sxclDesign design /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power
design rUseSfeDefParser  1
design rSuppressStdout  1
design calLef /home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power/voltus_dummy.lef
design calDef voltus_dummy.def
sxclPowerMeter ChipPwr design
create_result_json -dir {/home/e.radionova/Desktop/digital_flow_2026/lab5_s13207/run/voltus.dynamic/out/dynamic_power}