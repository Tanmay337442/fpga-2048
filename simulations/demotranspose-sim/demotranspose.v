//HOLD KEY2 and tap KEY3 to reset to initial
//HOLD KEY1 and KEY0 and tap KEY3 to transpose

//Select if Transpose or not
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
module reg4(storedVal, initVal, enable, clock, reset, Q);
  input [3:0] storedVal, initVal;
  input clock;
  input reset;
  input enable;
  output reg [3:0] Q;

  always @ (posedge clock) begin
    if(!reset)begin
      Q<= initVal;
    end
   
    else if (enable) begin
      Q<=storedVal;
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

module demotranspose(KEY, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0);
  //Transpose will always make a register swap with the same register
 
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
  output [6:0] HEX5, HEX4, HEX3, HEX2, HEX1, HEX0;

  wire clock;
  wire enable;
  wire reset;

  //the enable for transpose
  wire transpose; //if transpose = 0 --> keep same, if transpose = 1 --> transpose

  wire [3:0] D00, D01, D02, D03, D10, D11, D12, D13, D20, D21, D22, D23, D30, D31, D32, D33;
  wire [3:0] R00, R01, R02, R03, R10, R11, R12, R13, R20, R21, R22, R23, R30, R31, R32, R33;
  wire [3:0] Q00, Q01, Q02, Q03, Q10, Q11, Q12, Q13, Q20, Q21, Q22, Q23, Q30, Q31, Q32, Q33;

  //Transopose:
  //2 4 2 4 2 8 --> 2 2 4 4 8 2

  assign transpose = ~KEY[0];
  assign enable = ~KEY[1];
  assign reset = KEY[2];
  assign clock = ~KEY[3];

  assign D00 = 4'b0001;
  assign D01 = 4'b0010;
  assign D02 = 4'b0001;
  assign D11 = 4'b0010;
  assign D10 = 4'b0001;
  assign D20 = 4'b0011;
 
  assign D03 = 4'b0000;
  assign D12 = 4'b0000;
  assign D13 = 4'b0000;
  assign D21 = 4'b0000;
  assign D22 = 4'b0000;
  assign D23 = 4'b0000;
  assign D30 = 4'b0000;
  assign D31 = 4'b0000;
  assign D32 = 4'b0000;
  assign D33 = 4'b0000;

  //Muxes to decide what goes into each box:
  mux2to1 mux0(Q00, Q00, transpose, R00);
  mux2to1 mux1(Q01, Q10, transpose, R01);
  mux2to1 mux2(Q02, Q20, transpose, R02);
  mux2to1 mux3(Q03, Q30, transpose, R03);
  mux2to1 mux4(Q10, Q01, transpose, R10);
  mux2to1 mux5(Q11, Q11, transpose, R11);
  mux2to1 mux6(Q12, Q21, transpose, R12);
  mux2to1 mux7(Q13, Q31, transpose, R13);
  mux2to1 mux8(Q20, Q02, transpose, R20);
  mux2to1 mux9(Q21, Q12, transpose, R21);
  mux2to1 mux10(Q22, Q22, transpose, R22);
  mux2to1 mux11(Q23, Q32, transpose, R23);
  mux2to1 mux12(Q30, Q03, transpose, R30);
  mux2to1 mux13(Q31, Q13, transpose, R31);
  mux2to1 mux14(Q32, Q23, transpose, R32);
  mux2to1 mux15(Q33, Q33, transpose, R33);


  //Registers for storing the grid values:
  reg4 storedR00(R00, D00, enable, clock, reset, Q00);
  reg4 storedR01(R01, D01, enable, clock, reset, Q01);
  reg4 storedR02(R02, D02, enable, clock, reset, Q02);
  reg4 storedR03(R03, D03, enable, clock, reset, Q03);
  reg4 storedR10(R10, D10, enable, clock, reset, Q10);
  reg4 storedR11(R11, D11, enable, clock, reset, Q11);
  reg4 storedR12(R12, D12, enable, clock, reset, Q12);
  reg4 storedR13(R13, D13, enable, clock, reset, Q13);
  reg4 storedR20(R20, D20, enable, clock, reset, Q20);
  reg4 storedR21(R21, D21, enable, clock, reset, Q21);
  reg4 storedR22(R22, D22, enable, clock, reset, Q22);
  reg4 storedR23(R23, D23, enable, clock, reset, Q23);
  reg4 storedR30(R30, D30, enable, clock, reset, Q30);
  reg4 storedR31(R31, D31, enable, clock, reset, Q31);
  reg4 storedR32(R32, D32, enable, clock, reset, Q32);
  reg4 storedR33(R33, D33, enable, clock, reset, Q33);

  HEXdisplay h0(Q00, HEX5);
  HEXdisplay h1(Q01, HEX4);
  HEXdisplay h2(Q10, HEX3);
  HEXdisplay h3(Q11, HEX2);
  HEXdisplay h4(Q02, HEX1);
  HEXdisplay h5(Q20, HEX0);

endmodule