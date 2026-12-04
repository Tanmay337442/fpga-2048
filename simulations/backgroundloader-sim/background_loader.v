`default_nettype none

/*  This code serves as an example that illustrates usage of the VGA output in the DE1-SoC 
 *  board. The code uses a VGA adapter to send pixel colors to the VGA display. To use the demo 
 *  first press KEY[0] to reset the circuit. It will display the contents of a video memory
 *  in the VGA adapter as a background image.
*/
module loss_vga(CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
	
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = 9;
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = 8;

	input wire CLOCK_50;	
	input wire [3:0] KEY;
	output wire [9:0] LEDR;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK;    

	// The four signals below are used in demos that actively draw pixels on top of the 
    // background MIF. In this example, only the background is drawn, so these signals are 
    // just used as placeholders in this very simple example.
	wire [8:0] color;        // used as placeholder.
    wire [nX-1:0] X;         // used as placeholder
    wire [nY-1:0] Y;         // used as placeholder
    wire write;              // used as placeholder
    
    assign color = 0;
    assign X = 0;
    assign Y = 0;
    assign write = 0;

    // instantiate the VGA adapter
    vga_adapter VGA (
        .resetn(KEY[0]),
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
		defparam VGA.BACKGROUND_IMAGE = "./MIF/loss_bmp_320_3.mif" ;
endmodule

module win_vga(CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
	
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = 9;
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = 8;

	input wire CLOCK_50;	
	input wire [3:0] KEY;
	output wire [9:0] LEDR;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK;    

	// The four signals below are used in demos that actively draw pixels on top of the 
    // background MIF. In this example, only the background is drawn, so these signals are 
    // just used as placeholders in this very simple example.
	wire [8:0] color;        // used as placeholder.
    wire [nX-1:0] X;         // used as placeholder
    wire [nY-1:0] Y;         // used as placeholder
    wire write;              // used as placeholder
    
    assign color = 0;
    assign X = 0;
    assign Y = 0;
    assign write = 0;

    // instantiate the VGA adapter
    vga_adapter VGA (
        .resetn(KEY[0]),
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
		defparam VGA.BACKGROUND_IMAGE = "./MIF/win_bmp_320_3.mif" ;
endmodule

module init_vga(CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
	
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = 9;
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = 8;

	input wire CLOCK_50;	
	input wire [3:0] KEY;
	output wire [9:0] LEDR;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK;    

	// The four signals below are used in demos that actively draw pixels on top of the 
    // background MIF. In this example, only the background is drawn, so these signals are 
    // just used as placeholders in this very simple example.
	wire [8:0] color;        // used as placeholder.
    wire [nX-1:0] X;         // used as placeholder
    wire [nY-1:0] Y;         // used as placeholder
    wire write;              // used as placeholder
    
    assign color = 0;
    assign X = 0;
    assign Y = 0;
    assign write = 0;

    // instantiate the VGA adapter
    vga_adapter VGA (
        .resetn(KEY[0]),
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
		defparam VGA.BACKGROUND_IMAGE = "./MIF/bmp_320_3.mif" ;
endmodule

module playing_vga(CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
	
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = 9;
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = 8;

	input wire CLOCK_50;	
	input wire [3:0] KEY;
	output wire [9:0] LEDR;
    output [7:0] VGA_R;
    output [7:0] VGA_G;
    output [7:0] VGA_B;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLANK_N;
    output VGA_SYNC_N;
    output VGA_CLK;    

	// The four signals below are used in demos that actively draw pixels on top of the 
    // background MIF. In this example, only the background is drawn, so these signals are 
    // just used as placeholders in this very simple example.
	wire [8:0] color;        // used as placeholder.
    wire [nX-1:0] X;         // used as placeholder
    wire [nY-1:0] Y;         // used as placeholder
    wire write;              // used as placeholder
    
    assign color = 0;
    assign X = 0;
    assign Y = 0;
    assign write = 0;

    // instantiate the VGA adapter
    vga_adapter VGA (
        .resetn(KEY[0]),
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
		defparam VGA.BACKGROUND_IMAGE = "./MIF/bmp_320_3.mif" ;
endmodule

module background_loader(screen_select, CLOCK_50, KEY, LEDR, VGA_R, VGA_G, VGA_B,
                VGA_HS, VGA_VS, VGA_BLANK_N, VGA_SYNC_N, VGA_CLK);
  input [1:0] screen_select; //provided by game state fsm

  input wire CLOCK_50;
  input wire [3:0] KEY;
  output wire [9:0] LEDR;
  output reg [7:0] VGA_R;
  output reg [7:0] VGA_G;
  output reg [7:0] VGA_B;
  output reg VGA_HS;
  output reg VGA_VS;
  output reg VGA_BLANK_N;
  output reg VGA_SYNC_N;
  output reg VGA_CLK;

  assign LEDR = 10'b0;

  // outputs of each screen 
  wire [7:0] R0, G0, B0, R1, G1, B1, R2, G2, B2, R3, G3, B3;
  wire HS0, VS0, BL0, SY0, CK0;
  wire HS1, VS1, BL1, SY1, CK1;
  wire HS2, VS2, BL2, SY2, CK2;
  wire HS3, VS3, BL3, SY3, CK3;

  init_vga S0 (.CLOCK_50(CLOCK_50), .KEY(KEY), .LEDR(), .VGA_R(R0), .VGA_G(G0), .VGA_B(B0),
                  .VGA_HS(HS0), .VGA_VS(VS0), .VGA_BLANK_N(BL0), .VGA_SYNC_N(SY0), .VGA_CLK(CK0));
  playing_vga S1 (.CLOCK_50(CLOCK_50), .KEY(KEY), .LEDR(), .VGA_R(R1), .VGA_G(G1), .VGA_B(B1),
                  .VGA_HS(HS1), .VGA_VS(VS1), .VGA_BLANK_N(BL1), .VGA_SYNC_N(SY1), .VGA_CLK(CK1));
  win_vga S2 (.CLOCK_50(CLOCK_50), .KEY(KEY), .LEDR(), .VGA_R(R2), .VGA_G(G2), .VGA_B(B2),
                  .VGA_HS(HS2), .VGA_VS(VS2), .VGA_BLANK_N(BL2), .VGA_SYNC_N(SY2), .VGA_CLK(CK2));
  loss_vga S3 (.CLOCK_50(CLOCK_50), .KEY(KEY), .LEDR(), .VGA_R(R3), .VGA_G(G3), .VGA_B(B3),
                  .VGA_HS(HS3), .VGA_VS(VS3), .VGA_BLANK_N(BL3), .VGA_SYNC_N(SY3), .VGA_CLK(CK3));

  //Depending on the FSM state, it will display the appropriate screen on the VGA
  always@(*) begin
    case(screen_select)
      2'b00: begin
        VGA_R = R0; VGA_G = G0; VGA_B = B0; VGA_HS = HS0; VGA_VS = VS0; VGA_BLANK_N = BL0; VGA_SYNC_N = SY0; VGA_CLK = CK0;
      end

      2'b01: begin
        VGA_R = R1; VGA_G = G1; VGA_B = B1; VGA_HS = HS1; VGA_VS = VS1; VGA_BLANK_N = BL1; VGA_SYNC_N = SY1; VGA_CLK = CK1;
      end

      2'b10: begin
        VGA_R = R2; VGA_G = G2; VGA_B = B2; VGA_HS = HS2; VGA_VS = VS2; VGA_BLANK_N = BL2; VGA_SYNC_N = SY2; VGA_CLK = CK2;
      end

      2'b11: begin
        VGA_R = R3; VGA_G = G3; VGA_B = B3; VGA_HS = HS3; VGA_VS = VS3; VGA_BLANK_N = BL3; VGA_SYNC_N = SY3; VGA_CLK = CK3;
      end
    endcase
  end
endmodule

