// wire all logic-related modules together
module gamecontroller(clk, resetn, key, grid, state, score, score_enable);
    input clk, resetn;
    input [3:0] key;
    output [63:0] grid; // current grid
    output [1:0] state;
    output [31:0] score;
    output score_enable;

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
    // wire key_enable_initial; // pulse high one clock cycle during a move press
    wire key_enable; // delayed enable from key_enable_initial to account for logic timing
    // reg [2:0] key_delay;
    wire valid_enable; // remains high when a move is valid
    wire [63:0] updated_grid;
    wire [31:0] score_to_add;
    /*
    always @(posedge clk) begin
        if (!resetn) begin
            key_delay <= 3'b000;
        end
        else begin
            key_delay <= {key_delay[1:0], key_enable_initial};
        end
    end

    assign key_enable = key_delay[2];
    */

    // output move_2bit and key_enable, move_2bit sticks to the last move made
    inputcontroller inputcontrol(clk, resetn, key, move_2bit, key_enable);
    // input the move and grid to get the updated grid and score to add to the current score
    // updating the grid will only take place based on the key_enable pulse
    movecontroller movecontrol(move_2bit, grid, updated_grid, score_to_add);
    // valid_enable needed to check if a new 2 should be added
    validitychecker validitycheck(updated_grid, grid, valid_enable);

    wire random_complete;
    wire [63:0] random_grid; // grid to be output from random generator
    wire random_enable; // enable 2 generation
    // FSM for accepting valid moves when keys are pressed and adding 2's after moves
    // state for no action, adding 2, and adding it to memory
    parameter [1:0] WAITING = 2'b00, GENERATING = 2'b01, SAVING = 2'b10;
    reg [1:0] generatorstate;
    assign random_enable = (generatorstate == GENERATING);
    always @(posedge clk) begin
        if (!resetn) begin
			generatorstate <= WAITING;
		end
        else begin
            case (generatorstate)
                WAITING:
                    if (move_enable && valid_enable && key_enable) begin
                        generatorstate <= GENERATING;
                    end
                GENERATING:
                    // when complete save the grid
                    if (random_complete) begin
                        generatorstate <= SAVING;
                    end
                SAVING:
                    // once saved (one cycle needed) transition back to waiting
                    generatorstate <= WAITING;
                default: generatorstate <= WAITING;
            endcase
        end
    end
    // initialize random 2 generator
    random generator(clk, resetn, random_enable, grid, random_grid, random_complete);

    // possible game states
    parameter [1:0] INIT = 2'b00, PLAYING = 2'b01, WIN = 2'b10, LOSS = 2'b11;

    // grid memory read/write
    reg memory_enable;
    reg [63:0] grid_in;
    always @(*) begin
        grid_in = grid;
        memory_enable = 1'b0;
        if (state == INIT) begin
            grid_in = initialized_grid;
            memory_enable = 1'b1;
        end
        else if (generatorstate == SAVING) begin
            grid_in = random_grid;
            memory_enable = 1'b1;
        end
        else if (generatorstate == WAITING && move_enable && valid_enable && key_enable) begin
            grid_in = updated_grid;
            memory_enable = 1'b1;
        end
    end
    gridmemory memory(grid_in, memory_enable, clk, resetn, grid);

    // once a move is completed, need to enable scoring which will only occur for one cycle
    // must be allowed to make a move, the move must be valid, and key enable will only pulse high one cycle
    assign score_enable = (generatorstate == WAITING && move_enable && valid_enable && key_enable);
    scoreCalc scorecalc(score_to_add, clk, score_enable, resetn, score);
endmodule
