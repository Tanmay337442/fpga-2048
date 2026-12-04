# stop any simulation that is currently running
quit -sim

# create the default "work" library
vlib work;

# compile the Verilog source code in the parent folder
# (background_loader.v must contain init_vga, playing_vga, win_vga and loss_vga too,
#  and the vga_adapter files plus ./MIF folder must be reachable from this folder;
#  add more vlog lines here if vga_adapter lives in separate files)
vlog ../background_loader.v
# compile the Verilog code of the testbench
vlog *.v
# start the Simulator, including some libraries that may be needed
vsim work.testbench -Lf 220model -Lf altera_mf_ver -Lf verilog
# show waveforms specified in wave.do
do wave.do
# advance the simulation the desired amount of time
run 200 us