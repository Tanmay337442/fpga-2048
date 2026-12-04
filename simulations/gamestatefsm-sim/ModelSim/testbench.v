`timescale 1ns / 1ps

module testbench();
        parameter CLOCK_PERIOD = 10;

        reg clock, reset, initialized, win, loss;
        wire [1:0] y;
        wire move_enable;
        wire [1:0] screen_select;

        gamestatefsm U1 (clock, reset, initialized, win, loss, y, move_enable, screen_select);

        initial begin
                clock <= 1'b0;
        end
        always @ (*)
        begin : Clock_Generator
                #((CLOCK_PERIOD) / 2) clock <= ~clock;
        end

        initial begin
                reset <= 1'b1; initialized <= 1'b0; win <= 1'b0; loss <= 1'b0;   // reset -> I

                #10 reset <= 1'b0;                      
                #20 initialized <= 1'b1;                
                #10 initialized <= 1'b0;                
                #20 win <= 1'b1;                        
                #10 win <= 1'b0; loss <= 1'b1;          
                #10 loss <= 1'b0;
                #10 reset <= 1'b1;                      

                #10 reset <= 1'b0; initialized <= 1'b1; 
                #10 initialized <= 1'b0;
                #10 loss <= 1'b1;                       
                #10 loss <= 1'b0; win <= 1'b1;          
                #10 win <= 1'b0;
                #10 reset <= 1'b1;                      

                #10 reset <= 1'b0; initialized <= 1'b1; 
                #10 initialized <= 1'b0; win <= 1'b1; loss <= 1'b1; 
                #10 win <= 1'b0; loss <= 1'b0;
                #10 reset <= 1'b1;                      

                #10 reset <= 1'b1; initialized <= 1'b1; 
                #10 reset <= 1'b0;                      
                #10 initialized <= 1'b0; reset <= 1'b1; 
                #10 reset <= 1'b0;
        end
endmodule