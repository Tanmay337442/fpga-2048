module scoreCalc(receivedScore, clock, enable, resetn, updatedScore);
  input [31:0] receivedScore;
  input clock;
  input enable;
  input resetn;
  output reg [31:0] updatedScore;

  always@(posedge clock) begin
    if(!resetn) begin
      updatedScore <= 32'd0;
    end

    else if (enable) begin
      updatedScore <= updatedScore + receivedScore;
    end
  end
endmodule