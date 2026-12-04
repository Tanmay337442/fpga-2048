onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -label KEY -radix binary /testbench/KEY
add wave -noupdate -label HEX5 -radix hexadecimal /testbench/HEX5
add wave -noupdate -label HEX4 -radix hexadecimal /testbench/HEX4
add wave -noupdate -label HEX3 -radix hexadecimal /testbench/HEX3
add wave -noupdate -label HEX2 -radix hexadecimal /testbench/HEX2
add wave -noupdate -label HEX1 -radix hexadecimal /testbench/HEX1
add wave -noupdate -label HEX0 -radix hexadecimal /testbench/HEX0
add wave -noupdate -divider internal
add wave -noupdate -label clock -radix binary /testbench/U1/clock
add wave -noupdate -label reset -radix binary /testbench/U1/reset
add wave -noupdate -label enable -radix binary /testbench/U1/enable
add wave -noupdate -label transpose -radix binary /testbench/U1/transpose
add wave -noupdate -label Q00 -radix hexadecimal /testbench/U1/Q00
add wave -noupdate -label Q01 -radix hexadecimal /testbench/U1/Q01
add wave -noupdate -label Q10 -radix hexadecimal /testbench/U1/Q10
add wave -noupdate -label Q11 -radix hexadecimal /testbench/U1/Q11
add wave -noupdate -label Q02 -radix hexadecimal /testbench/U1/Q02
add wave -noupdate -label Q20 -radix hexadecimal /testbench/U1/Q20
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 80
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
