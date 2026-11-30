module inputcontroller(clk, resetn, key1, move_2bit, key_enable);
    input clk, resetn;
    input [3:0] key1;
    output reg [1:0] move_2bit; // left bit gives transpose, right bit gives flip
    // thus 00 is left, 01 is right, 10 is up, 11 is down
    // match key3 left key2 right key1 up key0 down
    // only want to allow one key press at a time - thus keypressed stores whether a key is pressed currently
    reg keypressed;
    // enable will tell the game state fsm whether to actually allow the move through since
    // a key can't be held and trigger many moves
    output reg key_enable;

	reg [3:0] key2, key;
    always @(posedge clk) begin
        if (!resetn) begin
            key2 <= 4'b1111;
            key <= 4'b1111;
        end
        else begin
            key2 <= key1;
            key <= key2;
        end
    end

    always @(posedge clk) begin
        if (!resetn) begin
            keypressed <= 1'b0;
            move_2bit <= 2'b00;
            key_enable <= 1'b0;
        end
        else begin
            // set enable low
            key_enable <= 1'b0;
            // make sure a key is pressed by itself, if two pressed it prioritizes by LRUD
            if (!key[3] & !keypressed) begin
                move_2bit <= 2'b00; // set encoded move
                keypressed <= 1'b1; // set keypressed high
                key_enable <= 1'b1; // set enable high
            end
            else if (!key[2] & !keypressed) begin
                move_2bit <= 2'b01;
                keypressed <= 1'b1;
                key_enable <= 1'b1;
            end
            else if (!key[1] & !keypressed) begin
                move_2bit <= 2'b10;
                keypressed <= 1'b1;
                key_enable <= 1'b1;
            end
            else if (!key[0] & !keypressed) begin
                move_2bit <= 2'b11;
                keypressed <= 1'b1;
                key_enable <= 1'b1;
            end
            // reset keypressed if nothing is being held
            else if (key[3] & key[2] & key[1] & key[0] & keypressed) begin
                keypressed <= 1'b0;
            end
        end
    end
endmodule