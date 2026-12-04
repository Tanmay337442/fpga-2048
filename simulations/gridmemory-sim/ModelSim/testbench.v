`timescale 1ns / 1ps

module testbench();

        parameter CLOCK_PERIOD = 10;

        reg [63:0] grid_in;
        reg enable, reset;
        reg clock;
        wire [63:0] grid_out;

        gridmemory U1 (grid_in, enable, clock, reset, grid_out);

        initial begin
                clock <= 1'b0;
        end
        always @ (*)
        begin : Clock_Generator
                #((CLOCK_PERIOD) / 2) clock <= ~clock;
        end

        initial begin
               
                grid_in <= 64'h1213210000311111; enable <= 0; reset <= 0;

                #20 reset <= 1; 

                #20 enable <= 1;                                              
                #10 enable <= 0;

                grid_in <= 64'h0110022001100100;

                #20 enable <= 1;  
                #10 enable <= 0;

                #20 reset <= 0;          
                #20 reset <= 1;
        end
endmodule