`timescale 1ns / 1ps

module testbench();
        reg [3:0] KEY;
        wire [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;
        demotranspose U1 (KEY, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0);

        initial begin
                KEY <= 4'b1111;

                #10 KEY <= 4'b1011;
                #10 KEY <= 4'b0011;                                         
                #10 KEY <= 4'b1011;
                #10 KEY <= 4'b1111;

                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b0100;                                 
                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b1111;

                #10 KEY <= 4'b1110;
                #10 KEY <= 4'b0110;                                         
                #10 KEY <= 4'b1110;
                #10 KEY <= 4'b1111;

                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b0100;                                   
                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b1111;

                #10 KEY <= 4'b1101;
                #10 KEY <= 4'b0101;                               
                #10 KEY <= 4'b1101;
                #10 KEY <= 4'b1111;

       
                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b0100;                                         
                #10 KEY <= 4'b1100;
                #10 KEY <= 4'b1111;

                #10 KEY <= 4'b1011;
                #10 KEY <= 4'b0011;                                        
                #10 KEY <= 4'b1011;
                #10 KEY <= 4'b1111;
        end
endmodule