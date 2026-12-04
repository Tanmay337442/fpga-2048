`timescale 1ns / 1ps

module testbench();

        parameter CLOCK_PERIOD = 20;   // 50 MHz

        reg [1:0] screen_select;
        reg CLOCK_50;
        reg [3:0] KEY;
        wire [9:0] LEDR;
        wire [7:0] VGA_R, VGA_G, VGA_B;
        wire VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK;

        background_loader U1 (screen_select, CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                              VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);

        initial begin
                CLOCK_50 <= 1'b0;
        end
        always @ (*)
        begin : Clock_Generator
                #((CLOCK_PERIOD) / 2) CLOCK_50 <= ~CLOCK_50;
        end

        // KEY[0] is the active-low reset for the VGA adapters.
        // Each screen is held for 40 us (the first 2 us of the VGA scan, plus a long hold).
        initial begin

                screen_select <= 2'b00; KEY <= 4'b1110;      // reset pressed, init screen

                #200 KEY <= 4'b1111;                         // release reset

                #40000 screen_select <= 2'b01;               // playing screen
                #40000 screen_select <= 2'b10;               // win screen
                #40000 screen_select <= 2'b11;               // loss screen
                #40000 screen_select <= 2'b00;               // back to init screen
        end
endmodule