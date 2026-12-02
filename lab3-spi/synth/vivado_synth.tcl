# Vivado (non-project mode): synthesis + implementation of spi_master for Artix-7.
# Run from the lab3-spi folder:  vivado -mode batch -source synth/vivado_synth.tcl
# Change PART if the teacher specifies another FPGA (Basys 3: xc7a35tcpg236-1).
set PART xc7a35tcpg236-1
file mkdir synth/vivado

read_verilog {rtl/spi_master_tx.v rtl/spi_master_rx.v rtl/spi_master.v}
read_xdc synth/spi_master.xdc

synth_design -top spi_master -part $PART
report_utilization -file synth/vivado/utilization_synth.txt

opt_design
place_design
route_design

report_utilization    -file synth/vivado/utilization_impl.txt
report_timing_summary -file synth/vivado/timing_summary.txt

# Fmax = 1 / (T - WNS), T = 20 ns
set wns  [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
set fmax [expr {1000.0 / (20.0 - $wns)}]
puts [format "WNS = %.3f ns, Fmax = %.1f MHz" $wns $fmax]
