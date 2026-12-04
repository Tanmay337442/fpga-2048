//HOLD KEY0 and KEY1 together, then tap KEY3 to flip
//HOLD KEY2 and tap KEY3 to reset

//Select if flip will operate or not
module mux2to1 (x,y,s,f);
  input [3:0] x, y;
  input s;
  output reg [3:0] f;

  always@(*)begin
    //flip = 0
    if(s == 1'b0) begin
      f = x;
    end

    //flip = 1
    else if (s == 1'b1) begin
      f = y;
    end
  end
endmodule

//Store the values of each grid in reg4
module reg4(R00, R01, R02, R03, enable, clock, reset, Q00, Q01, Q02, Q03);
  input [3:0] R00, R01, R02, R03;
  input clock;
  input reset;
  input enable;
  output reg [3:0] Q00, Q01, Q02, Q03;

  always @ (posedge clock) begin
    if(!reset)begin
      Q00<= 4'b0001;
      Q01<= 4'b0010;
      Q02<= 4'b0001;
      Q03<= 4'b0011;
    end
   
    else if (enable) begin
      Q00<=R00;
      Q01<=R01;
      Q02<=R02;
      Q03<=R03;
    end
  end
endmodule


module HEXdisplay(c, HEX);
  input [3:0] c;
  output [6:0] HEX;

  assign HEX[6] = 1'b0;
  assign HEX[5] = ~c[1];
  assign HEX[4] = ~c[0];
  assign HEX[3] = ~c[0];
  assign HEX[2] = ~c[1];
  assign HEX[1] = 1'b0;
  assign HEX[0] = ~c[0];
endmodule

module demoflip(KEY, HEX3, HEX2, HEX1, HEX0);
  //Want to FLIP the order of tiles as if a vertical line was across the middle
  //2 4 8 16 --> 16 8 4 2
  //Flip module will accomodate each ROW, then multiple rows flipping can be instantiated

  //Each box is its own register:
  //Per row: 4 registers, entire grid: 16 registers

  //Each register stores a 4-bit value (4-bit registers)

  /*
  Encoding:
  0 = 0000
  2 = 0001
  4 = 0010
  8 = 0011
  16 = 0100
  32 = 0101
  64 = 0110
  128 = 0111
  256 = 1000
  512 = 1001
  1024 = 1010
  2048 = 1011
  */
  input [3:0] KEY;
  output [6:0] HEX3, HEX2, HEX1, HEX0;

  wire clock;
  wire enable;
  wire reset;
  wire flip; //0 --> no flip, 1 --> flip
  //D00 D01 D02 D03 -->if flip is 0
  //D03 D02 D01 D00 -->if flip is 1

  wire [3:0] R00, R01, R02, R03;
  wire [3:0] Q00, Q01, Q02, Q03;

  assign flip = ~KEY[0];
  assign enable = ~KEY[1];
  assign reset = KEY[2];
  assign clock = ~KEY[3];

  //Muxes to decide what goes into each box:
  mux2to1 mux0(Q00, Q03, flip, R00);
  mux2to1 mux1(Q01, Q02, flip, R01);
  mux2to1 mux2(Q02, Q01, flip, R02);
  mux2to1 mux3(Q03, Q00, flip, R03);

  //Registers for storing the grid values:
  reg4 row_reg(R00, R01, R02, R03, enable, clock, reset, Q00, Q01, Q02, Q03);

  HEXdisplay h0(Q00, HEX3);
  HEXdisplay h1(Q01, HEX2);
  HEXdisplay h2(Q02, HEX1);
  HEXdisplay h3(Q03, HEX0);

endmodule