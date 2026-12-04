`timescale 1ns / 1ps

module testbench();

        parameter CLOCK_PERIOD = 10;

        reg [31:0] receivedScore;
        reg enable, reset;
        reg clock;
        wire [31:0] updatedScore;

        scoreCalc U1 (receivedScore, clock, enable, reset, updatedScore);

        initial begin
                clock <= 1'b0;
        end
        always @ (*)
        begin : Clock_Generator
                #((CLOCK_PERIOD) / 2) clock <= ~clock;
        end

        // reset is active low. Rising clock edges at 5, 15, 25, ... ns.
        // receivedScore is always a power of 2, and each add equals the current
        // score, so updatedScore doubles each time and stays a power of 2.
        initial begin

                receivedScore <= 32'd2; enable <= 0; reset <= 0;     // async reset asserted -> score 0

                #20 reset <= 1;                                      // t = 20: release reset

                #10 receivedScore <= 32'd2; enable <= 1;             // t = 30: add 2 at 35 ns -> 2
                #10 receivedScore <= 32'd4; enable <= 0;             // t = 40: enable low, hold at 2

                #10 receivedScore <= 32'd2; enable <= 1;             // t = 50: 2 + 2 -> 4
                #10 receivedScore <= 32'd4;                          // t = 60: 4 + 4 -> 8
                #10 receivedScore <= 32'd8;                          // t = 70: 8 + 8 -> 16
                #10 receivedScore <= 32'd16;                         // t = 80: 16 + 16 -> 32
                #10 receivedScore <= 32'd32;                         // t = 90: 32 + 32 -> 64
                #10 receivedScore <= 32'd64;                         // t = 100: 64 + 64 -> 128
                #10 receivedScore <= 32'd128;                        // t = 110: 128 + 128 -> 256 (no wrap, output is 32-bit)
                #10 receivedScore <= 32'd256;                        // t = 120: 256 + 256 -> 512
                #10 enable <= 0;                                     // t = 130: hold at 512

                #12 reset <= 0;                                      // t = 142: async reset mid-cycle -> score clears right away

                #8  receivedScore <= 32'h40000000; enable <= 1;      // t = 150: 2^30, enable while in reset -> stays 0

                #20 reset <= 1;                                      // t = 170: release reset, 0 + 2^30 -> 2^30 (175),
                                                                     //          2^30 + 2^30 -> 2^31 (185)
                #20 receivedScore <= 32'h80000000;                   // t = 190: 2^31 + 2^31 = 2^32 -> wraps to 0 (195, 32-bit overflow)

                #10 receivedScore <= 32'd2;                          // t = 200: 0 + 2 -> 2 (205)
                #10 enable <= 0;                                     // t = 210: hold at 2

                #10 reset <= 0;                                      // t = 220: reset clears score
        end
endmodule