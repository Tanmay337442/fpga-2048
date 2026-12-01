module inputcontroller(clk, resetn, key, move_2bit, key_enable);
    input clk, resetn;
    input [3:0] key;
    output reg [1:0] move_2bit; // left bit gives transpose, right bit gives flip
    // thus 00 is left, 01 is right, 10 is up, 11 is down
    // match key3 left key2 right key1 up key0 down

    reg [3:0] prev_key;
    wire [3:0] new_key;
    assign new_key = prev_key & ~key;

    // enable will tell the game state fsm whether to actually allow the move through since
    // a key can't be held and trigger many moves
    output reg key_enable;

    always @(posedge clk) begin
        if (!resetn) begin
            prev_key <= 4'b1111;
            move_2bit <= 2'b00;
            key_enable <= 1'b0;
        end
        else begin
            prev_key <= key;
            // set enable low
            key_enable <= 1'b0;
            // make sure a key is pressed by itself, if two pressed it prioritizes by LRUD
            if (new_key[3]) begin
                move_2bit <= 2'b00; // set encoded move
                key_enable <= 1'b1; // set enable high
            end
            else if (new_key[2]) begin
                move_2bit <= 2'b01;
                key_enable <= 1'b1;
            end
            else if (new_key[1]) begin
                move_2bit <= 2'b10;
                key_enable <= 1'b1;
            end
            else if (new_key[0]) begin
                move_2bit <= 2'b11;
                key_enable <= 1'b1;
            end
        end
    end
endmodule