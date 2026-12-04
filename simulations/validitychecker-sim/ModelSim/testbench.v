`timescale 1ns / 1ps

module testbench();
        reg [63:0] updated_grid, current_grid;
        wire [63:0] new_grid;
        validitychecker U1 (updated_grid, current_grid, new_grid);

        initial begin
                updated_grid <= 64'h1210120030000000; current_grid <= 64'h1210120030000000;

                #20 updated_grid <= 64'h1210120030000001; current_grid <= 64'h1210120030000000;      

                #20 updated_grid <= 64'h1310120030000000; current_grid <= 64'h1210120030000000;    

                #20 updated_grid <= 64'h1110006000121001; current_grid <= 64'h1210120030000000;  

                #20 updated_grid <= 64'h1110006000121001; current_grid <= 64'h1110006000121001;    

                #20 updated_grid <= 64'h2234322890101234; current_grid <= 64'h1110006000121001; 
        end
endmodule