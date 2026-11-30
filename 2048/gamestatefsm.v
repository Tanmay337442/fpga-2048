module gamestatefsm (clock, resetn, initialized, win, loss, y, move_enable, screen_select);
  input clock;
  input resetn;
  input initialized;
  input win;
  input loss;
  output reg [1:0] y;
  output reg move_enable;
  output reg [1:0] screen_select;

  //encoding
  parameter [1:0] INIT = 2'b00, PLAYING = 2'b01, WIN = 2'b10, LOSS = 2'b11;

  reg [1:0] Y;

  //Remember current state + reset:
  always @(posedge clock) begin
    if (!resetn)
      y <= INIT;
    else
      y <= Y;
  end

  //FSM:
  always @(*) begin
    case (y)
      INIT: begin
        if (initialized) //given by Init
          Y = PLAYING;
        else
          Y = INIT;
      end

      PLAYING: begin
        if (win) //given by Win/loss checker
          Y = WIN;
        else if (loss) //given by win/loss checker
          Y = LOSS;
        else
          Y = PLAYING;
      end

      //reset == 1 already in register above
      WIN: begin
        Y = WIN;
      end

      //reset == 1 already in register above
      LOSS: begin
        Y = LOSS;
      end

      default: begin
        Y = INIT;
      end
    endcase
  end

  //Outputs
  always @(*) begin
    case (y)
      INIT: begin
        move_enable   = 1'b0; //cant move when initializing
        screen_select = 2'b00; //select screen --> 00
      end

      PLAYING: begin
        move_enable   = 1'b1; //can move
        screen_select = 2'b01; //select screen --> 01
      end

      WIN: begin
        move_enable   = 1'b0; //can't move when won
        screen_select = 2'b10; //select screen --> 10
      end

      LOSS: begin
        move_enable   = 1'b0; //cant move when lost
        screen_select = 2'b11; //select screen --> 11
      end

      default: begin
        move_enable   = 1'b0; //default cases 
        screen_select = 2'b00; //default cases
      end
    endcase
  end
endmodule
