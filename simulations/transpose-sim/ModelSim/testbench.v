`timescale 1ns / 1ps

module testbench();
        reg [63:0] grid_in;
        reg transpose_enable;
        wire [63:0] grid_out;

        transpose U1 (grid_in, transpose_enable, grid_out);

        initial begin
                grid_in <= 64'h1210120030000000; transpose_enable <= 0;     
                #20 grid_in <= 64'h1111000011110011; transpose_enable <= 0; 

                #20 grid_in <= 64'h1111000011110011; transpose_enable <= 1; 
                #20 grid_in <= 64'h1210120030000000; transpose_enable <= 1; 

                #20 grid_in <= 64'h1130220010000000; transpose_enable <= 1; 

                #20 transpose_enable <= 0;                                  
        end
endmodule