onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label updated_grid -radix hexadecimal /testbench/updated_grid
add wave -noupdate -label current_grid -radix hexadecimal /testbench/current_grid
add wave -noupdate -label new_grid -radix hexadecimal /testbench/new_grid
add wave -noupdate -divider internal
add wave -noupdate -label enable -radix binary /testbench/U1/enable
add wave -noupdate -label enableCheck -radix binary /testbench/U1/enableCheck
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 120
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
WaveRestoreZoom {0 ps} {120 ns}
