module top(CLOCK_50, SW, KEY, LEDR, VGA_R, VGA_G, VGA_B, VGA_HS, VGA_VS,
           VGA_BLANK_N, VGA_SYNC_N, VGA_CLK, PS2_CLK, PS2_DAT);

	parameter RESOLUTION = "320x240"; // "640x480" "320x240" "160x120"
    parameter COLOR_DEPTH = 9; // 9 6 3
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);

	input CLOCK_50;	
	input [3:0] KEY;
	input [9:0] SW;
    input PS2_CLK;         // PS2 Clock
    input PS2_DAT;         // PS2 Data
	output [9:0] LEDR;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK;    

	// fire reset when SW9 is up for now (later use KEY0 and replace keys with PS2 keyboard)
    wire reset1;
	reg reset2, resetn;
    assign reset1 = KEY[0];
    always @(posedge CLOCK_50) begin
        reset2 <= reset1;
        resetn <= reset2;
    end

    wire [3:0] key;
    keyboardcontroller keyboardcontrol(CLOCK_50, resetn, PS2_CLK, PS2_DAT, key);

	// game logic wiring
	wire [63:0] grid; // current grid
	wire [1:0] state;
	wire [31:0] score;
    wire [39:0] BCDScore;
	gamecontroller gamecontrol(CLOCK_50, resetn, key, grid, state, score);

	// INIT = 2'b00, PLAYING = 2'b01, WIN = 2'b10, LOSS = 2'b11
	assign LEDR[1:0] = state; // light up LEDRs based on states
    assign LEDR[9:6] = ~key;
	assign LEDR[5:2] = 4'b0;

	wire [COLOR_DEPTH-1:0] color;
    wire [nX-1:0] X;
    wire [nY-1:0] Y;
    wire write;

    scoreconversion convertscore(score, BCDScore); 

	// rendering wiring
	render renderer(CLOCK_50, resetn, grid, state, BCDScore, X, Y, color, write);

	// instantiate VGA adapter
    vga_adapter VGA (
        .resetn(resetn),
        .clock(CLOCK_50),
        .color(color),
        .x(X),
        .y(Y),
        .write(write),
        .VGA_R(VGA_R),
        .VGA_G(VGA_G),
        .VGA_B(VGA_B),
        .VGA_HS(VGA_HS),
        .VGA_VS(VGA_VS),
        .VGA_BLANK_N(VGA_BLANK_N),
        .VGA_SYNC_N(VGA_SYNC_N),
        .VGA_CLK(VGA_CLK));
		defparam VGA.RESOLUTION = RESOLUTION;
        // by default show grid as background image
		defparam VGA.BACKGROUND_IMAGE = "./MIF/grid_bg.mif";
		defparam VGA.COLOR_DEPTH = COLOR_DEPTH;
endmodule
