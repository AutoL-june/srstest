# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1_srs_ila/srs4201test_1_system/_ide/scripts/debugger_srs4201test_1-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1_srs_ila/srs4201test_1_system/_ide/scripts/debugger_srs4201test_1-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent JTAG-HS3 210299B92F9B" && level==0 && jtag_device_ctx=="jsn-JTAG-HS3-210299B92F9B-23727093-0"}
fpga -file /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1/g32_logic.runs/impl_1/LiDAR_wrapper.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1_srs_ila/LiDAR_wrapper/export/LiDAR_wrapper/hw/LiDAR_wrapper.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1_srs_ila/srs4201test_1/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow /home/juney/workspace/G32_EM_proj/G32_B1_R200/g32_b1_srs_ila/srs4201test_1/Debug/srs4201test_1.elf
configparams force-mem-access 0
bpadd -addr &main
