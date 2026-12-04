onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label clock -radix binary /testbench/clock
add wave -noupdate -label reset -radix binary /testbench/reset
add wave -noupdate -label enable -radix binary /testbench/enable
add wave -noupdate -label grid_in -radix hexadecimal /testbench/grid_in
add wave -noupdate -label grid_out -radix hexadecimal /testbench/grid_out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 80
configure wave -valuecolwidth 80
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {140 ns}
