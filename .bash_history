ls
vivado 
/tools
ls
ls -a
pwd
cd
cd home
hw_server
ls /tools
cd run
ls /Xilinx
ls /tools/Xilinx
lsusb
ip addr
76 updates can be applied immediately.
3 of these updates are standard security updates.
To see these additional updates run: apt list --upgradable
Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status
Last login: Thu Apr 30 03:45:21 2026 from 10.30.200.59
kn33@hft01:~$ 
vivado mode -tcl
/tools/Xilinx
vivado -mode tcl
ls /tools/Xilinx/Vivado
vivado -mode tcl
source /tools/Xilinx/Vivado/2024.2/settings64.sh
kn33@hft01:~$ ls /tools/Xilinx/Vivado
2024.2
kn33@hft01:~$ vivado -mode tcl
vivado: command not found
kn33@hft01:~$ ls /tools/Xilinx/Vivado
2024.2
kn33@hft01:~$ vivado -mode tcl
vivado: command not found
vivado -mode tcl
xsdb
ls -lh ~/open_nic_shell.bit
ls
hostname -I
ls -lh ~/open_nic_shell.bit
ls
lspci
make 
which vivado
ls
git clone kn33@hft01:~$ make 
kn33@hft01:~$ make 
make: *** No targets specified and no makefile found.  Stop.
kn33@hft01:~$ which vivado
kn33@hft01:~$ ls
open_nic_shell.bit
kn33@hft01:~$ git clone https:/github.com/Xilinx/open-nic-driver.git
git clone https:/github.com/Xilinx/open-nic-driver.git
git clone https://github.com/Xilinx/open-nic-driver.git
ls
cd open-nic-driver
ls
make
source /tools/Xilinx/Vivado/2024.2/settings64.sh
ls
ls /tools/Xilinx
groups
ls
insmod oinc.ko
find . -name "onic.ko"
insmod oinc.ko
ls /oinc.ko
insmod ./oinc.ko
insmod ./onic.ko
groups
lsmod | grep -i onic
ip link show
ethtool -i ens18f0
grep -H " " /sys/class/net/*/device/driver/module | grep onic
ethtool -i enp130s0f0
ethtool -i ens1f0
lpsci -d 10ee:
lspci -d 10ee:
source /tools/Xilinx/Vivado/2024.2/settings64.sh
vivado -mode batch -source program_fpga.tcl -tclargs open_nic_shell.bit
sude apt-get update && sudo apt-get install libtinfo5
sudo apt-get update && sudo apt-get install libtinfo5
find /lin /usr/lib -name "libtinfo.so.6" 2>/dev/null
ln -s /lib/x86_64-linux-gnu/libtinfo.so.6 ./libtinfo.so.5
export LD_LIBRARY_PATH=.:$LD_LIBRARY_PATH
vivado -mode batch -source program_fpga.tcl -tclargs open_nic_shell.bit
find .. -name "program_fpga.tcl"
find ~ -name "program_fpga.tcl"
ls -d ~/open_nic_shell
xbutil examine
/opt/xilinx/xrt/bit/xbmgmt program --device 0000:83:00.0 --immage open_nic_shell.bit
/opt/xilinx/xrt/bin/xbmgmt program --device 0000:83:00.0 --image open_nic_shell.bit
/opt/xilinx/xrt/bin/xbmgmt program --device 0000:83:00.1 --image open_nic_shell.bit
/opt/xilinx/xrt/bin/xbmgmt program --user --device 0  --image open_nic_shell.bit
/opt/xilinx/xrt/bin/xbmgmt program --user --device 0000:83:00.0  --image open_nic_shell.bit
/opt/xilinx/xrt/bin/xbmgmt program -d 0000:83:00.0 -u open_nic_shell.bit
sudo /opt/xilinx/xrt/bin/xbmgmt program -d 0000:83:00.0 -u open_nic_shell.bit
cd ~/open-nic-shell
grep -rnw . -e "opennic"
ls
git clone https://github.com/Xilinx/open-nic-shell.git
cd open-nic-shell
ls -F
cat > /tmp/check_u55c.tcl <<'EOF'

puts "Parts:"
puts [get_parts *xcuc*]
puts [get_parts *xcu55c*]
puts "Board parts:"
puts [get_board_parts *au55c*]
exit
EOF

vivado -mode batch -source /tmp/check_u55c.tcl
ls
module spider vivado
source /tools/Xilinx/Vivado/2023.2/settings64.sh
ls
cd
/tools
cd /tools
ls
find / -name setting64.sh 2>/dev/null
source /tools/Xilinx/Vivado/2024.2/settings64.sh
vivado -mode batch -source /tmp/check_u55c.tcl
ls
cd
ls
cd open-nic-shell/
vivado -mode batch -source /tmp/check_u55c.tcl
find /usr/lib -name "libtinfo.so.6*" 2>/dev/null
ls
cd
mkdir -p ~/my_libs
ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so.6 ~/my_libs/libtinfo.so.5
export LD_LIBRARY_PATH=~/my_libs:$LD_LIBRARY_PATH
ls
cd open-nic-shell/
vivado -mode batch -source /tmp/check_u55c.tcl
set_param board.repoPaths [list "/home/kn33/open-nic-shell/board_files"]
ls
vivado -mode batch -tclargs "set_param board.repoPaths [list /home/kn33/open-nic-shell/board_files]" -source /tmp/check_u55c.tcl
cat > /tmp/check_u55c.tcl<<'EOF'
puts "Checking for AU55C Board..."
set_param board.repoPaths [list "/home/kn33/open-nic-shell/board_files"]

puts [get_board_parts *au55c*]
exit
EOF

vivado -mode batch -source /tmp/check_u55c.tcl
mkdir -p ~/opennic_backups
tar -czf ~/opennic_backups/open-nic-shell-before-dfx-$(date +%Y%m%d-%H%M%S).tar.gz \
cp src/open_nic_shell.sv src/open_nic_shell.sv.bak_dfx
ls
cp src/cmac_subsystem/cmac_subsystem.sv src/cmac_subsystem/cmac_rp_wrapper.sv
python3 -<<'PY'
from pathlib import Path

p = Path("src/cmac_subsystem/cmac_rp_wrapper.sv")
s = p.read_text()

s = s.replace("module cmac_subsystem #(", "module cmac_rp_wrapper #(", 1)
s = s.replace("endmodule: cmac_subsystem", "endmodule: cmac_rp_wrapper", 1)

p.write_text(s)
print("Wrote", p)
PY

Wrote src/cmac_subsystem/cmac_rp_wrapper.sv 
python 3-<<'PY'
from pathlib import Path

p = Path("src/open_nic_shell.sv")
s = p.read_text()

old = """    cmac_subsystem #(
      .CMAC_ID     (i),
      .MIN_PKT_LEN (MIN_PKT_LEN),
      .MAX_PKT_LEN (MAX_PKT_LEN)
    ) cmac_subsystem_inst ("""

new = """    cmac_rp_wrapper #(
      .CMAC_ID     (i),
      .MIN_PKT_LEN (MIN_PKT_LEN),
      .MAX_PKT_LEN (MAX_PKT_LEN)
    ) cmac_subsystem_inst ("""

if old not in s:
    raise SystemExit("Could not find exact cmac_subsystem instantiation block")

s = s.replace(old, new, 1)
p.write_text(s)
print("Patched", p)
PY

python3 --<<'PY'
from pathlib import Path

p = Path("src/open_nic_shell.sv")
s = p.read_text()

old = """    cmac_subsystem #(
      .CMAC_ID     (i),
      .MIN_PKT_LEN (MIN_PKT_LEN),
      .MAX_PKT_LEN (MAX_PKT_LEN)
    ) cmac_subsystem_inst ("""

new = """    cmac_rp_wrapper #(
      .CMAC_ID     (i),
      .MIN_PKT_LEN (MIN_PKT_LEN),
      .MAX_PKT_LEN (MAX_PKT_LEN)
    ) cmac_subsystem_inst ("""

if old not in s:
    raise SystemExit("Could not find exact cmac_subsystem instantiation block")

s = s.replace(old, new, 1)
p.write_text(s)
print("Patched", p)
PY

grep -Rni "cmac_rp_wrapper" src/open_nic_shell.sv src/cmac_subsystem/cmac_rp_wrapper.sv
grep -n "cmac_rp_wrapper" src/open_nic_shell.sv
sed -n '860,880p' src/open_nic_shell.sv
cp build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr \
cd ~/open-nic-shell
cp build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr \
ls
grep -Rni "cmac_rp_wrapper" src/open_nic_shell.sv src/cmac_subsystem/cmac_rp_wrapper.sv
cd
~/open-nic-shell
cd ~/open-nic-shell
cp build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr    build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr.bak_dfx
ls
cd script/
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
kn33@hft01:~/open-nic-shell/script$ vivado -mode batch -source build.tcl -tclargs -board au55c
vivado: command not found
source /tools/Xilinx/Vivado/2024.2/settings64.sh
export LD_LIBRARY_PATH=~mp_libs:$LD_LIBRARY_PATH
export LD_LIBRARY_PATH=~my_libs:$LD_LIBRARY_PATH
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
export LD_LIBRARY_PATH=/home/kn33/my_libs
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
ls
cd open-nic-shell
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
source /tools/Xilinx/Vivado/2024.2/settings64.sh
export LD_LIBRARY_PATH=/home/kn33/my_libs
cd script/
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
find build/ -name "*.xpr"
vivado -mode batch -source build.tcl -tclargs -board au55c -impl 1
find build/ -name *.xpr*
ls
cd ..
find build/ -name *.xpr*
cp build/au55c/open_nic_shell/open_nic_shell.xpr build/au55c/open_nic_shell/open_nic_shell.xpr.bak_dfx
ls
cp build/au55c/open_nic_shell/open_nic_shell.xpr build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr.bak_dfx
cp build/au55c/open_nic_shell/open_nic_shell.xpr build/au55c/open_nic_shell/open_nic_shell.xpr.bak_dfx
python3 - <<'PY'
from pathlib import Path

p = Path("build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr")
s = p.read_text()

needle = '<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_subsystem.sv">'
insert = '''<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_rp_wrapper.sv">
        <FileInfo>
          <Attr Name="UsedIn" Val="synthesis"/>
          <Attr Name="UsedIn" Val="implementation"/>
          <Attr Name="UsedIn" Val="simulation"/>
        </FileInfo>
      </File>
      ''' + needle

if "cmac_rp_wrapper.sv" not in s:
    if needle not in s:
        raise SystemExit("Could not find cmac_subsystem.sv XML entry")
    s = s.replace(needle, insert, 1)

p.write_text(s)
print("patched", p)
PY

kn33@hft01:~/open-nic-shell$ python3 - <<'PY'
> from pathlib import Path3 ; free physical = 39117 ; free virtual = 59269
> 
> p = Path("build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr")
> s = p.read_text()
> 
> needle = '<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_subsystem.sv">'
> insert = '''<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_rp_wrapper.sv">
>         <FileInfo>
>           <Attr Name="UsedIn" Val="synthesis"/>
>           <Attr Name="UsedIn" Val="implementation"/>
>           <Attr Name="UsedIn" Val="simulation"/>
>         </FileInfo>
>       </File>
>       ''' + needle
> 
> if "cmac_rp_wrapper.sv" not in s:
>     if needle not in s:
>         raise SystemExit("Could not find cmac_subsystem.sv XML entry")
>     s = s.replace(needle, insert, 1)
>  free physical = 39101 ; free virtual = 59255
> p.write_text(s)sync_inst/arststages_ff[1], BUFG insertion was skipped due to possible timing degradation.
> print("patched", p)_sync_inst/arststages_ff[1], BUFG insertion was skipped due to possible timing degradation.
> PYUFG Driver: 0, Skipped due to Placement/Routing Conflicts: 0, Skipped due to Timing Degradation:
Traceback (most recent call last):
  File "<stdin>", line 4, in <module>
  File "/usr/lib/python3.10/pathlib.py", line 1134, in read_text
    with self.open(mode='r', encoding=encoding, errors=errors) as f: free physical = 39108 ; free virtual = 59262
  File "/usr/lib/python3.10/pathlib.py", line 1119, in open
    return self._accessor.open(self, mode, buffering, encoding, errors,
FileNotFoundError: [Errno 2] No such file or directory: 'build/au55c_first_au55c_2port_pf2/ope3 ; free physical = 39112 ; free virtual = 59266
n_nic_shell/open_nic_shell.xpr'
kn33@hft01:~/open-nic-shell$ 


cp build/au55c/open_nic_shell/open_nic_shell.xpr build/au55c/open_nic_shell/open_nic_shell.xpr.bak_dfx
python3 - <<'PY'
from pathlib import Path

p = Path("build/au55c/open_nic_shell/open_nic_shell.xpr")
if not p.exists():
    raise SystemExit(f"Error: {p} does not exist. Check your path!")

s = p.read_text()
needle = '<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_subsystem.sv">'
insert = '''<File Path="$PPRDIR/../../../src/cmac_subsystem/cmac_rp_wrapper.sv">
        <FileInfo>
          <Attr Name="UsedIn" Val="synthesis"/>
          <Attr Name="UsedIn" Val="implementation"/>
          <Attr Name="UsedIn" Val="simulation"/>
        </FileInfo>
      </File>
      ''' + needle

if "cmac_rp_wrapper.sv" not in s:
    if needle not in s:
        raise SystemExit("Could not find cmac_subsystem.sv XML entry in the project file!")
    s = s.replace(needle, insert, 1)
    p.write_text(s)
    print("SUCCESS: Project patched cleanly!")
else:
    print("NOTE: Project was already patched.")
PY

cat > /tmp/test_cmac_rp_compile.tcl<<'EOF'
open_project
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1

puts "Checking cmac_rp_wrapper file:"
puts [get_files *cmac_rp_wrapper.sv]

reset_run synth_1
launch_runs synth_1 -jobs 8
wait_on_run synth_1

open_run synth_1
puts "CMAC subsystem cells:"
foreach c [get_cells -hierarchical -quiet *cmac_subsystem_inst] {
    puts $c
}

exit
EOF

vivado -mode batch -source /tmp/test_cmac_rp_compile.tcl | tee ~/cmac_rp_compile_test.log
cat << 'EOF' > /tmp/test_cmac_rp_compile.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1

puts "Checking cmac_rp_wrapper file:"
puts [get_files *cmac_rp_wrapper.sv]

reset_run synth_1
launch_runs synth_1 -jobs 8
wait_on_run synth_1

open_run synth_1
puts "CMAC subsystem cells:"
foreach c [get_cells -hierarchical -quiet *cmac_subsystem_inst] {
    puts $c
}

exit
EOF

vivado -mode batch -source /tmp/test_cmac_rp_compile.tcl | tee ~/cmac_rp_compile_test.log
grep -n "ERROR:" ~/cmac_rp_compile_test.log | head -20
grep -n "CMAC subsystem cells" -A20 ~/cmac_rp_compile_test.log
cat << 'EOF' > /tmp/check_ports.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
open_run synth_1

puts "========================================"
puts "VERIFYING CMAC INTERFACES IN NETLIST:"
puts "========================================"
set cells [get_cells -hierarchical -quiet *cmac_subsystem_inst]
foreach c $cells {
    puts "Found interface: $c"
}
puts "Total interfaces found: [llength $cells]"
puts "========================================"
exit
EOF

vivado -mode batch -source /tmp/check_ports.tcl
cat << 'EOF' > /tmp/final_timing_closure.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1

# Force global synthesis to re-evaluate our wrapper routing structures
reset_run synth_1
launch_runs synth_1 -jobs 8
wait_on_run synth_1
open_run synth_1

# Secure both ports if present in the netlist
set cmac0 "cmac_port[0].cmac_subsystem_inst"
set_property HD.RECONFIGURABLE true [get_cells $cmac0]

# Set up the proven floorplan fence boundaries
if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} {
    create_pblock pblock_cmac0
}
add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}

# =================================================================
# AGGRESSIVE TIMING CLOSURE & RETIMING ENGINE
# =================================================================
puts "CRITICAL: Launching register retiming to break boundary bottlenecks..."
opt_design -directive ExploreWithRemap -retiming

puts "CRITICAL: Launching placement exploration..."
place_design -directive Explore

puts "CRITICAL: Running physical optimization to fix high fanout nets..."
phys_opt_design -directive AggressiveExplore

puts "CRITICAL: Launching aggressive routing passes..."
route_design -directive Explore

puts "CRITICAL: Final post-route optimization cleanup..."
phys_opt_design -directive AggressiveExplore

# Verify if timing crossed the finish line
report_timing_summary -delay_type min_max -max_paths 10 -file /home/kn33/open-nic-shell/timing_summary_final.rpt

# Save our hard work
write_checkpoint -force /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit

exit
EOF

vivado -mode batch -source /tmp/final_timing_closure.tcl | tee ~/final_timing_closure.log
INFO: [Memdata 28-144] Successfully populated the BRAM INIT strings from the following elf fil free physical = 38922 ; free virtual = 59247
es: /home/kn33/open-nic-shell/build/au55c/vivado_ip/cms_subsystem_0/fw/cms_xcu55.elf /home/kn3
3/open-nic-shell/build/au55c/vivado_ip/cms_subsystem_0/fw/cms_xcu55.elf /home/kn33/open-nic-sh
ell/build/au55c/vivado_ip/cms_subsystem_0/fw/cms_xcu55.elf -0.001 | INFO: [Project 1-1687] 133 scoped IP constraints or related sub-commands were skipped due to s
ynthesis logic optimizations usually triggered by constant connectivity or unconnected output 
pins. To review the skipped constraints and messages, run the command 'set_param netlist.IPMsg
Filtering false' before opening the design. free physical = 38933 ; free virtual = 59258
Netlist sorting complete. Time (s): cpu = 00:00:00.04 ; elapsed = 00:00:00.03 . Memory (MB): p
eak = 5826.348 ; gain = 0.000 ; free physical = 46332 ; free virtual = 66536
INFO: [Project 1-111] Unisim Transformation Summary:
T, DSP_PREADD, DSP_PREADD_DATA): 4 instances
open_run: Time (s): cpu = 00:03:55 ; elapsed = 00:02:30 . Memory (MB): peak = 5826.348 ; gain  free physical = 38937 ; free virtual = 59264
= 4160.438 ; free physical = 46332 ; free virtual = 66536
# set cmac0 "cmac_port[0].cmac_subsystem_inst"
# set_property HD.RECONFIGURABLE true [get_cells $cmac0] free physical = 38936 ; free virtual = 59263
INFO: [Vivado 12-24630] Instance: 'cmac_port[0].cmac_subsystem_inst' is a DFX HD.RECONFIGURABL
E module.
# if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} {
#     create_pblock pblock_cmac0
# }
# add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
INFO: [Constraints 18-4422] SNAPPING_MODE is set so implementation will use the DERIVED_RANGES
# set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
# resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}
# puts "CRITICAL: Launching register retiming to break boundary bottlenecks..."
CRITICAL: Launching register retiming to break boundary bottlenecks...
# opt_design -directive ExploreWithRemap -retiming
ERROR: [Common 17-170] Unknown option '-retiming', please type 'opt_design -help' for usage in
fo.
at << 'EOF' > /tmp/final_timing_closure.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1

# Since synthesis passed perfectly, we can skip re-running it and open it instantly!
open_run synth_1

set cmac0 "cmac_port[0].cmac_subsystem_inst"
set_property HD.RECONFIGURABLE true [get_cells $cmac0]

if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} {
    create_pblock pblock_cmac0
}
add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}

# =================================================================
# FIXED TIMING CLOSURE RUN
# =================================================================
puts "Launching optimization passes..."
opt_design -directive ExploreWithRemap

puts "CRITICAL: Launching placement exploration with register retiming..."
place_design -directive Explore -retiming

puts "CRITICAL: Running physical optimization to fix high fanout nets..."
phys_opt_design -directive AggressiveExplore

puts "CRITICAL: Launching aggressive routing passes..."
route_design -directive Explore

puts "CRITICAL: Final post-route optimization cleanup..."
phys_opt_design -directive AggressiveExplore

# Verify if timing crossed the finish line
report_timing_summary -delay_type min_max -max_paths 10 -file /home/kn33/open-nic-shell/timing_summary_final.rpt

# Save our hard work
write_checkpoint -force /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit

exit
EOF

vivado -mode batch -source /tmp/final_timing_closure.tcl | tee ~/final_timing_closure.log
rm -f /tmp/final_timing_closure.tcl 
cat << 'EOF' > /tmp/final_timing_closure.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1
open_run synth_1
set cmac0 "cmac_port[0].cmac_subsystem_inst"
set_property HD.RECONFIGURABLE true [get_cells $cmac0]
if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} { create_pblock pblock_cmac0 }
add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}
puts "Launching optimization passes..."
opt_design -directive ExploreWithRemap
puts "Launching placement with retiming..."
place_design -directive Explore -retiming
puts "Running physical optimization..."
phys_opt_design -directive AggressiveExplore
puts "Launching routing..."
route_design -directive Explore
puts "Final post-route cleanup..."
phys_opt_design -directive AggressiveExplore
report_timing_summary -delay_type min_max -max_paths 10 -file /home/kn33/open-nic-shell/timing_summary_final.rpt
write_checkpoint -force /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit
exit
EOF

head -n 5 /tmp/final_timing_closure.tcl 
vivado -mode batch -source /tmp/final_timing_closure.tcl | tee ~/final_timing_closure.log
vivado -mode tcl
find /opt/Xilinx/ -name "*.lic" 2>/dev/null
env | grep -i XILINX
find /tools/XILINX/ -name "*.lic" 2>/dev/null
env | grep -i LICENSE
find /tools/Xilinx/ -name "*.lic"
export XILINXD_LICENSE_FILE=/tools/Xilinx/Vivado/2024.2/data/ip/core_licenses/Xilinx.lic:/tools/Xilinx/Vivado/2024.2/data/ip/core_licenses/XilinxFree.lic
vivado -mode tcl
netstat -tlnp 2>/dev/null | grep -E "2100|27000|27001|lmgrd"
ls
vivado -mode tcl
exho $XILINXD_LICENSE_FILE
echo $XILINXD_LICENSE_FILE
ls
cd open-nic-shell
ls
cd script 
echo $XILINXD_LICENSE_FILE
export XILINXD_LICENSE_FILE=/tools/Xilinx/Vivado/2024.2/data/ip/core_licenses/Xilinx.lic:/tools/Xilinx/Vivado/2024.2/data/ip/core_licenses/XilinxFree.lic
echo $XILINXD_LICENSE_FILE
vivado -mode tcl
source /tools/Xilinx/Vivado/2024.2/settings64.sh
vivado -mode tcl
sudo ln -s /lib/x86_64-linux-gnu/libtinfo.so.6 /lib/x86_64-linux-gnu/libtinfo.so.5
ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so.6 ~/my_libs/libtinfo.so.5
export LD_LIBRARY_PATH=~/my_libs:$LD_LIBRARY_PATH
echo $LD_LIBRARY_PATH
vivado -mode tcl
pwd
exec grep -A 5 "Network Interface Card" xinfo.txt
vlm
mkdir -p ~/.Xilinx
ls
mv ~/Xilinx.lic ~/.Xilinx/
ls -l ~/.Xilinx/
echo 'export XILINXD_LICENSE_FILE="$HOME/.Xilinx"' >> ~/.bashrc
source ~/.bashrc
nano ~/.bashrc
source ~/.bashrc
source /tools/Xilinx/Vivado/2024.2/settings64.sh
vivado -mode tcl
LM_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmdiag
LM_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/lmutil lmdiag
ls
LM_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/lmutil lmdiag
find /tools/Xilinx/ -name lmutil
export XILINXD_LICENSE_FILE="$HOME/.Xilinx"
sed -i '/10.30.200.59/d' ~/.bashrc
echo 'export XILINXD_LICENSE_FILE="$HOME/.Xilinx"' >> ~/.bashrc
source ~/.bashrc
source /tools/Xilinx/Vivado/2024.2/settings64.sh
ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so.6 ~/my_libs/libtinfo.so.5
export LD_LIBRARY_PATH=~/my_libs:$LD_LIBRARY_PATH
vivado -mode tcl -exec tclsh << 'EOF'
set features [list cmac_usplus cmac_an_lt]
foreach f $features {
    set status [check_node_license $f]
    puts "FEATURE: $f -> STATUS: $status"
}
exit
EOF

vivado -mode tcl -eval "puts \"STATUS: [check_node_license cmac_usplus]\""
echo "puts \"STATUS: [check_node_license cmac_usplus]\"" | vivado -mode tcl
echo "puts \"STATUS: [get_licenses cmac_usplus]\"" | vivado -mode tcl
ls
sed -i '/LM_LICENSE_FILE/d' ~/.bashrc
sed -i '/XILINXD_LICENSE_FILE/d' ~/.bashrc
echo 'export LM_LICENSE_FILE="$HOME/.Xilinx:2100@10.30.200.59"' >> ~/.bashrc
echo 'export XILINXD_LICENSE_FILE="$HOME/.Xilinx:2100@10.30.200.59"' >> ~/.bashrc
source ~/.bashrc
export LM_LICENSE_FILE="2100@10.30.200.59"
vivado -mode batch -eval "if {[get_param -quiet ip.enable_license_checker] ne \"\"} {puts \"LIC_CHECK_READY\"}" -exec tclsh << 'EOF'
set result [catch {validate_ip_license -core cmac_usplus} msg]
puts "----------------------------------------"
puts "LICENSE STATUS FOR CMAC: $msg"
puts "----------------------------------------"
exit
EOF

cat << 'EOF' > /tmp/test_network_lic.tcl
create_project -force network_test /tmp/network_test -part xcu55c-fsvh2892-2L-e
update_ip_catalog
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 2.6 -module_name test_cmac
generate_target all [get_files /tmp/network_test/network_test.srcs/sources_1/ip/test_cmac/test_cmac.xci]
synth_design -top test_cmac -part xcu55c-fsvh2892-2L-e
exit
EOF

LM_LICENSE_FILE="2100@10.30.200.59" vivado -mode batch -source /tmp/test_network_lic.tclcat << 'EOF' > /tmp/test_network_lic.tcl
create_project -force network_test /tmp/network_test -part xcu55c-fsvh2892-2L-e
update_ip_catalog
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 2.6 -module_name test_cmac
generate_target all [get_files /tmp/network_test/network_test.srcs/sources_1/ip/test_cmac/test_cmac.xci]
synth_design -top test_cmac -part xcu55c-fsvh2892-2L-e
exit
EOF

cat << 'EOF' > /tmp/test_network_lic.tcl
create_project -force network_test /tmp/network_test -part xcu55c-fsvh2892-2L-e
update_ip_catalog
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 2.6 -module_name test_cmac
generate_target all [get_files /tmp/network_test/network_test.srcs/sources_1/ip/test_cmac/test_cmac.xci]
synth_design -top test_cmac -part xcu55c-fsvh2892-2L-e
exit
EOF

vivado -mode batch -source /tmp/test_network_lic.tcl
cat << 'EOF' > /tmp/test_network_lic.tcl
create_project -force network_test /tmp/network_test -part xcu55c-fsvh2892-2L-e
update_ip_catalog
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 3.1 -module_name test_cmac
generate_target all [get_files /tmp/network_test/network_test.srcs/sources_1/ip/test_cmac/test_cmac.xci]
synth_design -top test_cmac -part xcu55c-fsvh2892-2L-e
exit
EOF

vivado -mode batch -source /tmp/test_network_lic.tcl
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmcheckout cmac_usplus
LM_LICENSE_FILE="2100@10.30.200.59" $(find /tools/Xilinx/Vivado/2024.2/ -name lmutil -type f -print -quit) lmcheckout cmac_usplus
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -tclargs cmac_usplus -eval 'puts "RESULT: [get_license_status -feature $argv]"'
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -tclargs cmac_usplus -eval 'puts "RESULT: [get_license_status -feature $argv]"' | grep "RESULT:"
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -exec tclsh -c 'set status [get_license_status -feature cmac_usplus]; set f [open "~/lic_truth.txt" w]; puts $f "THE_STATUS_IS: $status"; close $f'
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -eval 'puts "========================================"; puts "CMAC LICENSE STATUS: [get_license_status -feature cmac_usplus]"; puts "========================================"'
echo 'puts "========================================"; puts "CMAC LICENSE STATUS: [get_license_status -feature cmac_usplus]"; puts "========================================"; exit' > /tmp/check_cmac.tcl
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/check_cmac.tcl
echo 'puts "========================================"; puts "CMAC LICENSE STATUS: [get_property STATUS [get_licenses -quiet cmac_usplus]]"; puts "========================================"; exit' > /tmp/check_cmac.tcl
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/check_cmac.tcl
LM_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmdiag
LM_LICENSE_FILE="2100@10.30.200.59" /tools/Xilinx/Vivado/2024.2/bin/vlm -batch -status
which lmutil || find /tools/Xilinx/ -name lmutil -type f 2>/dev/null
/tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmdiag -c "2100@10.30.200.59" -f cmac_usplus
/tools/Xilinx/2025.1/Vivado/bin/unwrapped/lnx64.o/lmutil lmdiag -c "2100@10.30.200.59" -f cmac_usplus
export LM_LICENSE_FILE="/home/kn33/.Xilinx/Xilinx.lic:2100@10.30.200.59"
export XILINXD_LICENSE_FILE="/home/kn33/.Xilinx/Xilinx.lic:2100@10.30.200.59"
/tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -eval 'create_project -in_memory -part xcu55c-fsvh2892-2L-e; create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 3.1 -module_name test_cmac; generate_target bitstream [get_files test_cmac.xci]; puts "SUCCESS: LOCAL LICENSE IS WORKING!"'
cat << 'EOF' > /tmp/test_bitstream_lic.tcl
create_project -in_memory -part xcu55c-fsvh2892-2L-e
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 3.1 -module_name test_cmac
catch {generate_target bitstream [get_files test_cmac.xci]} result
puts "========================================"
puts "RESULT: $result"
puts "========================================"
exit
EOF

/tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/test_bitstream_lic.tcl
cat << 'EOF' > /tmp/test_bitstream_lic.tcl
create_project -in_memory -part xcu55c-fsvh2892-2L-e
create_ip -name cmac_usplus -vendor xilinx.com -library ip -version 3.1 -module_name test_cmac
catch {generate_target all [get_files test_cmac.xci]} result
puts "========================================"
puts "RESULT: $result"
puts "========================================"
exit
EOF

/tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/test_bitstream_lic.tcl
cat << 'EOF' > /tmp/verify_local.tcl
create_project -in_memory -part xcu55c-fsvh2892-2L-e
set lic_list [get_licenses -quiet cmac_usplus]
puts "========================================"
if { [llength $lic_list] == 0 } {
    puts "VERIFICATION: No CMAC license found in current path!"
} else {
    foreach lic $lic_list {
        puts "FOUND LICENSE: [get_property FEATURE $lic]"
        puts "STATUS:        [get_property STATUS $lic]"
        puts "EXPIRATION:    [get_property EXPIRATION $lic]"
    }
}
puts "========================================"
exit
EOF

/tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/test_bitstream_lic.tcl
cat << 'EOF' > /tmp/verify_local.tcl
create_project -in_memory -part xcu55c-fsvh2892-2L-e
set lic_list [get_licenses -quiet cmac_usplus]
puts "========================================"
if { [llength $lic_list] == 0 } {
    puts "VERIFICATION: No CMAC license found in current path!"
} else {
    foreach lic $lic_list {
        puts "FOUND LICENSE: [get_property FEATURE $lic]"
        puts "STATUS:        [get_property STATUS $lic]"
        puts "EXPIRATION:    [get_property EXPIRATION $lic]"
    }
}
puts "========================================"
exit

exit

/tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -notrace -source /tmp/verify_local.tcl
find ~ -name "*.lic" -type f -exec grep -iH "cmac_usplus" {} \; 2>/dev/null
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1
# Open synthesis to apply constraints
open_run synth_1
set cmac0 "cmac_port[0].cmac_subsystem_inst"
set_property HD.RECONFIGURABLE true [get_cells $cmac0]
if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} {;     create_pblock pblock_cmac0; }
add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}
# =================================================================
# FIXED TIMING CLOSURE RUN WITH AGGRESSIVE OPTIMIZATION
# =================================================================
puts "Launching optimization passes with lookahead remapping..."
opt_design -directive ExploreWithRemap
puts "CRITICAL: Launching placement exploration with register retiming..."
# This forces Vivado to move registers around dynamically to fix internal setup slacks
place_design -directive Explore -retiming
puts "CRITICAL: Running pre-route physical optimization..."
phys_opt_design -directive AggressiveExplore
puts "CRITICAL: Launching aggressive routing passes..."
route_design -directive Explore
puts "CRITICAL: Final post-route optimization cleanup..."
# Crucial for DFX: This targets fixed partition pin routing delays
phys_opt_design -directive AggressiveExplore
# Verify if timing crossed the finish line
report_timing_summary -delay_type min_max -max_paths 10 -file /home/kn33/open-nic-shell/timing_summary_final.rpt
# Save our hard work
write_checkpoint -force /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit
cat << 'EOF' >> /tmp/final_timing_close.tcl
open_project /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.xpr
update_compile_order -fileset sources_1

# Open synthesis to apply constraints
open_run synth_1

set cmac0 "cmac_port[0].cmac_subsystem_inst"
set_property HD.RECONFIGURABLE true [get_cells $cmac0]

if {[llength [get_pblocks -quiet pblock_cmac0]] == 0} {
    create_pblock pblock_cmac0
}
add_cells_to_pblock [get_pblocks pblock_cmac0] [get_cells $cmac0]
set_property CONTAIN_ROUTING true [get_pblocks pblock_cmac0]
resize_pblock [get_pblocks pblock_cmac0] -add {CLOCKREGION_X0Y6:CLOCKREGION_X1Y6}

# =================================================================
# FIXED TIMING CLOSURE RUN WITH AGGRESSIVE OPTIMIZATION
# =================================================================
puts "Launching optimization passes with lookahead remapping..."
opt_design -directive ExploreWithRemap

puts "CRITICAL: Launching placement exploration with register retiming..."
place_design -directive Explore -retiming

puts "CRITICAL: Running pre-route physical optimization..."
phys_opt_design -directive AggressiveExplore

puts "CRITICAL: Launching aggressive routing passes..."
route_design -directive Explore

puts "CRITICAL: Final post-route optimization cleanup..."
phys_opt_design -directive AggressiveExplore

# Verify if timing crossed the finish line
report_timing_summary -delay_type min_max -max_paths 10 -file /home/kn33/open-nic-shell/timing_summary_final.rpt

# Save our hard work
write_checkpoint -force /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit

exit
EOF

vivado -mode batch -source /tmp/final_timing_closure.tcl | tee ~/final_dfx_timing.log
vivado -mode batch -tclargs "report_licensing"
vivado -mode batch -execute "report_licensing" > ~/vivado_license_report.txt
grep -i -E "cmac|100g" ~/vivado_license_report.txt -A 5
cp /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp /home/kn33/open-nic-shell/dfx_cmac0_CLOSED_AND_ROUTED_BACKUP.dcp
ls
killall -9 vivado_lab overland
export LM_LICENSE_FILE=2100@10.30.200.59
vivado -mode batch -execute "
  open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
  set cmac0 [get_cells -hierarchical -quiet *cmac_subsystem_inst]
  write_bitstream -force -cell [get_cells \$cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit
  exit
"
kill -9 $(pgrep -f vivado)
vivado -mode batch <<'EOF'
open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
set cmac0 "cmac_port[0].cmac_subsystem_inst"
write_bitstream -force -cell [get_cells $cmac0] /home/kn33/open-nic-shell/partial_cmac0_closed.bit
exit
EOF

pkill -9 -f vivado
pkill -9 -f overland
pkill -9 -f vivado
pkill -9 -f overland
kill -9 $(jobs -p) 2>/dev/null
mkdir -p /tmp/kn33_bitgen
cp /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp /tmp/kn33_bitgen/isolated_routed.dcp
echo 'open_checkpoint /tmp/kn33_bitgen/isolated_routed.dcp' > /tmp/kn33_bitgen/gen_bit.tcl
echo 'write_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit' >> /tmp/kn33_bitgen/gen_bit.tcl
echo 'exit' >> /tmp/kn33_bitgen/gen_bit.tcl
LM_LICENSE_FILE=2100@10.30.200.59 vivado -mode batch -source /tmp/kn33_bitgen/gen_bit.tcl -log /tmp/kn33_bitgen/bitgen.log -journal /tmp/kn33_bitgen/bitgen.jou > /tmp/kn33_bitgen/terminal.log 2>&1
cat /tmp/kn33_clean/result.log | grep -E "ERROR:|Bitgen Completed"
cat /tmp/kn33_bitgen/bitgen.log | grep -E "ERROR:|Bitgen Completed"
/tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmdiag -c 2100@10.30.200.59
XILINXD_LICENSE_FILE=2100@10.30.200.59 vivado -mode batch -source /tmp/kn33_bitgen/gen_bit.tcl -log /tmp/kn33_bitgen/bitgen.log
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/gen_bit.tcl -log /tmp/kn33_bitgen/bitgen_prof_fix.log
open_project /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr
cat << 'EOF' > /tmp/kn33_bitgen/license_fix.tcl
open_project /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/open_nic_shell.xpr
reset_run synth_1
upgrade_ip [get_ips *cmac*]
generate_target all [get_files *cmac*.xci]
launch_runs synth_1 -jobs 8
wait_on_run synth_1
exit
EOF

env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/license_fix.tcl -log /tmp/kn33_bitgen/synth_fix.log
cat << 'EOF' > /tmp/kn33_bitgen/license_fix.tcl
open_project [glob /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/*.xpr]
reset_run synth_1
upgrade_ip [get_ips *cmac*]
generate_target all [get_files *cmac*.xci]
launch_runs synth_1 -jobs 8
wait_on_run synth_1
exit
EOF

env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/license_fix.tcl -log /tmp/kn33_bitgen/synth_fix.log > /dev/null 2>&1 &
kn33@hft01:~$ cat << 'EOF' > /tmp/kn33_bitgen/license_fix.tcl
> open_project [glob /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shel; free physical = 37501 ; free virtual = 60234
l/*.xpr]
> reset_run synth_1
> upgrade_ip [get_ips *cmac*]
> generate_target all [get_files *cmac*.xci]
> launch_runs synth_1 -jobs 8
> wait_on_run synth_1
> exit; free physical = 37502 ; free virtual = 60237
> EOF
kn33@hft01:~$ 
kn33@hft01:~$ env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /to; free physical = 37502 ; free virtual = 60237
ols/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/license_fix.tcl -log 
/tmp/kn33_bitgen/synth_fix.log > /dev/null 2>&1 &
[1] 574566
ps -p 574566
ps -p 574566

echo -e "open_project [glob /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/*.xpr]\nreset_run synth_1\nupgrade_ip [get_ips *cmac*]\ngenerate_target all [get_files *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\nexit" > /tmp/kn33_bitgen/license_fix.tcl && env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/license_fix.tcl -log /tmp/kn33_bitgen/synth_fix.log > /dev/null 2>&1 &
jobs
cat /tmp/kn33_bitgen/synth_fix.log | grep -E "ERROR:|CRITICAL WARNING:|Completed"
clear
echo -e "open_project [glob /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/*.xpr]\nreset_run synth_1\nupgrade_ip [get_ips *cmac*]\ngenerate_target all [get_files *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\nopen_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit" > /tmp/kn33_bitgen/overnight_fix.tcl && env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/overnight_fix.tcl -log /tmp/kn33_bitgen/overnight_execution.log > /dev/null 2>&1 &
jobs
kn33@hft01:~$ jobs
[1]+  Running                 echo -e "open_project [glob /home/kn33/open-nic-shell/build/au55
c_first_au55c_2port_pf2/open_nic_shell/*.xpr]\nreset_run synth_1\nupgrade_ip [get_ips *cmac*]\
ngenerate_target all [get_files *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\
nopen_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp\nwrite_bitstream -force
 -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\
nexit" > /tmp/kn33_bitgen/overnight_fix.tcl && env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_L
ICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/
nano /tmp/kn33_bitgen/overnight_fix.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/overnight_fix.tcl -log /tmp/kn33_bitgen/overnight_execution.log &
lmutil lmstat -c 2100@10.30.200.59 -a 2>&1 | grep -i cmac
tail -50 /tmp/kn33_bitgen/overnight_execution.log
lmutil lmstat -c 2100@10.30.200.59 2>&1 | head -20
ls /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/*.xpr
find /home/kn33/open-nic-shell -name "*.xpr" 2>/dev/null
export LD_LIBRARY_PATH=~/my_libs:$LD_LIBRARY_PATH
source /tools/Xilinx/Vivado/2024.2/settings64.sh
cd /home/kn33/open-nic-shell/build/au55c_first_au55c_2port_pf2/open_nic_shell/
ls
cd open-nic-shell
ls
cd build
ls
cd au55c
ls
cd open_nic_shell/
ls
printf "open_project [glob *.xpr]\nreset_run synth_1\nupgrade_ip [get_ips *cmac*]\ngenerate_target all [get_files *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\nopen_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit\n" > /tmp/kn33_bitgen/overnight_fix.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/overnight_fix.tcl -log /tmp/kn33_bitgen/overnight_execution.log &
printf "open_project [glob *.xpr]\nreset_run synth_1\ngenerate_target all [get_files -filter {IS_SUBDESIGN == 0} *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\nopen_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit\n" > /tmp/kn33_bitgen/overnight_fix.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/overnight_fix.tcl -log /tmp/kn33_bitgen/overnight_execution.log &
export LD_LIBRARY_PATH=~/my_libs:$LD_LIBRARY_PATH
source /tools/Xilinx/Vivado/2024.2/settings64.sh
cd /home/kn33/open-nic-shell/build/au55c/open_nic_shell/
printf "open_project [glob *.xpr]\nreset_run synth_1\ngenerate_target all [get_files -filter {IS_SUBDESIGN == 0} *cmac*.xci]\nlaunch_runs synth_1 -jobs 8\nwait_on_run synth_1\nopen_run impl_1\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit\n" > /tmp/kn33_bitgen/overnight_fix.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/overnight_fix.tcl -log /tmp/kn33_bitgen/overnight_execution.log &
printf "open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcop\nupdate_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -from_file /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/synth_1/open_nic_shell.dcp\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit\n" > /tmp/kn33_bitgen/direct_stitch.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/direct_stitch.tcl -log /tmp/kn33_bitgen/direct_stitch.log &
printf "open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp\nupdate_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -from_file /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/synth_1/open_nic_shell.dcp\nwrite_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit\nexit\n" > /tmp/kn33_bitgen/direct_stitch.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59 /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /tmp/kn33_bitgen/direct_stitch.tcl -log /tmp/kn33_bitgen/direct_stitch.log &
cat -A /tmp/kn33_bitgen/direct_stitch.tcl
kn33@hft01:~/open-nic-shell/build/au55c/open_nic_shell$ cat -A /tmp/kn33_bitgen/direct_stitch.
tcl
open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp$
update_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -from_file /home/kn33/open-n
ic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/synth_1/open_nic_shell.dcp$
write_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/par
tial_cmac0_closed.bit$
cat > /tmp/kn33_bitgen/direct_stitch.tcl << 'EOF'
open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
update_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -black_box
update_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -from_file /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/synth_1/open_nic_shell.dcp
write_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit
exit
EOF

cat -A /tmp/kn33_bitgen/direct_stitch.tcl
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch   -source /tmp/kn33_bitgen/direct_stitch.tcl   -log /tmp/kn33_bitgen/direct_stitch.log &
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch   -source /tmp/kn33_bitgen/direct_stitch.tcl \
cat > /tmp/kn33_bitgen/direct_stitch.tcl << 'EOF'
open_checkpoint /home/kn33/open-nic-shell/dfx_cmac0_closed_routed.dcp
update_design -cells [get_cells cmac_port[0].cmac_subsystem_inst] -black_box
read_checkpoint -cell [get_cells cmac_port[0].cmac_subsystem_inst] /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/synth_1/open_nic_shell.dcp
write_bitstream -force -cell [get_cells cmac_port[0].cmac_subsystem_inst] /tmp/kn33_bitgen/partial_cmac0_closed.bit
exit
EOF

env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch   -source /tmp/kn33_bitgen/direct_stitch.tcl \
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch   -source /tmp/kn33_bitgen/direct_stitch.tcl   -log /tmp/kn33_bitgen/direct_stitch.log &
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch   -source /tmp/kn33_bitgen/direct_stitch.tcl \
find /home/kn33/open-nic-shell/build/au55c/open_nic_shell/ -name "*.dcp" | grep -i cmac
find /home/kn33/open-nic-shell/build/au55c/open_nic_shell/ -name "*.dcp" | grep -i "rp\|reconfig\|partial"
find /home/kn33/open-nic-shell/build/au55c/open_nic_shell/ -name "*.dcp" | sort
ls /home/kn33/open-nic-shell/build/au55c/open_nic_shell/open_nic_shell.runs/
env LM_LICENSE_FILE=2100@10.30.200.59 XILINXD_LICENSE_FILE=2100@10.30.200.59   /tools/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source /dev/stdin << 'EOF'get_param general.licenseStatus
exit
EOF

/tools/Xilinx/Vivado/2024.2/bin/lmutil lmstat -a -c 2100@10.30.200.59 2>&1 | grep -i "cmac\|100g\|error\|UP\|DOWN"
/tools/Xilinx/Vivado/2024.2/bin/lmutil lmstat -c 2100@10.30.200.59 2>&1
find /tools/Xilinx/Vivado/2024.2/ -name lmutil
/tools/Xilinx/Vivado/2024.2/bin/unwrapped/lnx64.o/lmutil lmstat -c 2100@10.30.200.59 -a
cd
ls
