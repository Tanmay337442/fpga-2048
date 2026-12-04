`timescale 1ns / 1ps

module testbench();
        reg [63:0] grid_in;
        reg flip_enable;
        wire [63:0] grid_out;

        flip U1 (grid_in, flip_enable, grid_out);

        initial begin
                grid_in <= 64'h1100000000000000; flip_enable <= 0;
                #20 grid_in <= 64'h1111000000000000; flip_enable <= 0;      

                #20 grid_in <= 64'h1100000000000000; flip_enable <= 1;      
                #20 grid_in <= 64'h1200000000000000; flip_enable <= 1;      

                #20 grid_in <= 64'h1213210000311111; flip_enable <= 1;      

                #20 flip_enable <= 0;
        end
endmodule