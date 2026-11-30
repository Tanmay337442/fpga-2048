//Double Dabble Algorithm for converting binary score to BCD

//Shift register + Checking every clump of 4 bits

//For every clump of 4 bits, if the value is >= 5:
//Add 3 to that clump of 4 bits (don't shift when you add it, shift it after adding if possible)
//Continue shifting until there is nothing left to shift in the original

module double_dabble_stage (bcdIn, binaryBit, bcdOut);
  input [39:0] bcdIn;
  input binaryBit;
  output reg [39:0] bcdOut;
  reg [39:0] temp;
  
  always @(*) begin
    temp = bcdIn;
    // Check each BCD digit

    if (temp[3:0] >= 5)
      temp[3:0] = temp[3:0] + 3;

    if (temp[7:4] >= 5)
      temp[7:4] = temp[7:4] + 3;

    if (temp[11:8] >= 5)
      temp[11:8] = temp[11:8] + 3;

    if (temp[15:12] >= 5)
      temp[15:12] = temp[15:12] + 3;

    if (temp[19:16] >= 5)
      temp[19:16] = temp[19:16] + 3;

    if (temp[23:20] >= 5)
      temp[23:20] = temp[23:20] + 3;

    if (temp[27:24] >= 5)
      temp[27:24] = temp[27:24] + 3;

    if (temp[31:28] >= 5)
      temp[31:28] = temp[31:28] + 3;

    if (temp[35:32] >= 5)
      temp[35:32] = temp[35:32] + 3;

    if (temp[39:36] >= 5)
      temp[39:36] = temp[39:36] + 3;

    //Shift left by one bit
    bcdOut[39:1] = temp[38:0];
    //temp[38:0] shifts 1 space left

    //Insert next binary bit
    bcdOut[0] = binaryBit;
end
endmodule

module scoreconversion(rawScore, BCDScore);
  input [31:0] rawScore;
  output [39:0] BCDScore; //max BCD can be is 40 bits

  wire [39:0] S0,S1,S2,S3,S4,S5,S6,S7,S8,S9,S10,S11,S12,S13,S14,S15,S16,S17,S18,S19,S20,S21,S22,S23,S24,S25,S26,S27,S28,S29,S30,S31,S32;

  assign S0 = 40'b0;

  //This is taking in the current "stage" for BCD, and the most left bit in the rawScore
  //Each line outputs the updated "stage" for BCD and then it goes to the next stage
  //This process is repeated until there is nothing left to shift in the rawScore
  double_dabble_stage stage1 (S0,  rawScore[31], S1);
  double_dabble_stage stage2 (S1,  rawScore[30], S2);
  double_dabble_stage stage3 (S2,  rawScore[29], S3);
  double_dabble_stage stage4 (S3,  rawScore[28], S4);
  double_dabble_stage stage5 (S4,  rawScore[27], S5);
  double_dabble_stage stage6 (S5,  rawScore[26], S6);
  double_dabble_stage stage7 (S6,  rawScore[25], S7);
  double_dabble_stage stage8 (S7,  rawScore[24], S8);
  double_dabble_stage stage9 (S8,  rawScore[23], S9);
  double_dabble_stage stage10 (S9,  rawScore[22], S10);
  double_dabble_stage stage11 (S10, rawScore[21], S11);
  double_dabble_stage stage12 (S11, rawScore[20], S12);
  double_dabble_stage stage13 (S12, rawScore[19], S13);
  double_dabble_stage stage14 (S13, rawScore[18], S14);
  double_dabble_stage stage15 (S14, rawScore[17], S15);
  double_dabble_stage stage16 (S15, rawScore[16], S16);
  double_dabble_stage stage17 (S16, rawScore[15], S17);
  double_dabble_stage stage18 (S17, rawScore[14], S18);
  double_dabble_stage stage19 (S18, rawScore[13], S19);
  double_dabble_stage stage20 (S19, rawScore[12], S20);
  double_dabble_stage stage21 (S20, rawScore[11], S21);
  double_dabble_stage stage22 (S21, rawScore[10], S22);
  double_dabble_stage stage23 (S22, rawScore[9],  S23);
  double_dabble_stage stage24 (S23, rawScore[8],  S24);
  double_dabble_stage stage25 (S24, rawScore[7],  S25);
  double_dabble_stage stage26 (S25, rawScore[6],  S26);
  double_dabble_stage stage27 (S26, rawScore[5],  S27);
  double_dabble_stage stage28 (S27, rawScore[4],  S28);
  double_dabble_stage stage29 (S28, rawScore[3],  S29);
  double_dabble_stage stage30 (S29, rawScore[2],  S30);
  double_dabble_stage stage31 (S30, rawScore[1],  S31);
  double_dabble_stage stage32 (S31, rawScore[0], S32);

  assign BCDScore = S32;
endmodule