onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label clock -radix binary /testbench/clock
add wave -noupdate -label reset -radix binary /testbench/reset
add wave -noupdate -label initialized -radix binary /testbench/initialized
add wave -noupdate -label win -radix binary /testbench/win
add wave -noupdate -label loss -radix binary /testbench/loss
add wave -noupdate -label y -radix binary /testbench/y
add wave -noupdate -label move_enable -radix binary /testbench/move_enable
add wave -noupdate -label screen_select -radix binary /testbench/screen_select
add wave -noupdate -divider internal
add wave -noupdate -label Y_next -radix binary /testbench/U1/Y
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 100
configure wave -valuecolwidth 60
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
WaveRestoreZoom {0 ps} {300 ns}
