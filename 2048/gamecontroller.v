// wire all logic-related modules together
module gamecontroller(clk, resetn, key, grid, state, score);
    input clk, resetn;
    input [3:0] key;
    output [63:0] grid; // current grid
    output [1:0] state;
    output [31:0] score;

    // game state and endchecker wiring
    wire initialized, win, loss, move_enable;
    wire [1:0] screen_select;
    wire [1:0] winloss_2bit;
    assign win = winloss_2bit[1];
    assign loss = winloss_2bit[0];
    gamestatefsm gamefsm(clk, resetn, initialized, win, loss, state, move_enable, screen_select);
    endchecker endcheck(grid, winloss_2bit);

    // initialize the grid
    wire [63:0] initialized_grid;
    init initialgrid(clk, resetn, initialized_grid, initialized);

    // movement logic wiring
    wire [1:0] move_2bit;
    wire key_enable; // pulse high one clock cycle during a move press
    wire valid_enable; // remains high when a move is valid
    wire [63:0] updated_grid;
    wire [31:0] score_to_add;

    // output move_2bit and key_enable, move_2bit sticks to the last move made
    inputcontroller inputcontrol(clk, resetn, key, move_2bit, key_enable);
    // input the move and grid to get the updated grid and score to add to the current score
    // updating the grid will only take place based on the key_enable pulse
    movecontroller movecontrol(move_2bit, grid, updated_grid, score_to_add);
    // valid_enable needed to check if a new 2 should be added
    validitychecker validitycheck(updated_grid, grid, valid_enable);

    // implement FSM here for accepting valid moves when keys are pressed and adding 2's after moves

    // once a move is completed, need to enable scoring which will only occur for one cycle
    // must be allowed to make a move, the move must be valid, and key enable will only pulse high one cycle
    wire score_enable = move_enable && valid_enable && key_enable;
    scoreCalc scorecalc(score_to_add, clk, score_enable, resetn, score);
endmodule
