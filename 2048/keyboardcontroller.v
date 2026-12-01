module keyboardcontroller(clk, resetn, PS2_CLK, PS2_DAT, key);
    input clk, resetn;
    input PS2_CLK;         // PS2 Clock
    input PS2_DAT;         // PS2 Data
    output reg [3:0] key;
    
    reg prev_ps2_clk;               // ps2_clk value in the previous clock cycle
    wire negedge_ps2_clk;           // used for PS2 keyboard signals
    wire ps2_rec;                   // set when a PS2 packet has been received
    reg [10:0] Serial;              // each PS2 serial data packet has 11 bits:
                                    // STOP (1) PARITY d7 d6 d5 d4 d3 d2 d1 d0 START (0)
    reg [3:0] Packet;               // used to know when 11 bits have been received
    wire [7:0] scancode;            // used to save the current ps2 scancode

    wire PS2_CLK_S, PS2_DAT_S;      // synchronized versions of PS2 signals

    sync S3(PS2_CLK, resetn, clk, PS2_CLK_S);
    sync S4(PS2_DAT, resetn, clk, PS2_DAT_S);

    always @(posedge clk) begin  // record PS2 clock value in previous CLOCK_50 cycle
        if (!resetn) begin
            prev_ps2_clk <= 1'b1;
        end
        else begin
            prev_ps2_clk <= PS2_CLK_S;
        end
    end

    // check when PS2_CLK has changed from 1 to 0
    assign negedge_ps2_clk = (prev_ps2_clk & !PS2_CLK_S);

    // save PS2 data packet
    always @(posedge clk) begin    // specify a 33-bit shift register
        if (resetn == 0)
            Serial <= 11'b0;
        else if (negedge_ps2_clk) begin
            Serial[9:0] <= Serial[10:1];
            Serial[10] <= PS2_DAT_S;
        end
    end
        
    // 'count' ps2 data bits
    always @(posedge clk) begin
        if (!resetn || Packet == 4'd11)
            Packet <= 4'd0;
        else if (negedge_ps2_clk) begin
            Packet <= Packet + 1'b1;
        end
    end
        
    // used to start an object move. Key press makes scancode/release/scancode, so we check
    // for Serial[30:23] == Serial[8:1]. Key repeat makes scancode/scancode/...
    assign ps2_rec = (Packet == 4'd11);
    assign scancode = Serial[8:1];

    // define WASD keys as parameters
    parameter [7:0] W = 8'h1D, A = 8'h1C, S = 8'h1B, D = 8'h23, RELEASE = 8'hF0;
    reg release_waiting;
    always @(posedge clk) begin
        if (!resetn) begin
            key <= 4'b1111;
            release_waiting <= 1'b0;
        end
        else if (ps2_rec) begin
            if (scancode == RELEASE) begin
                release_waiting <= 1'b1;
            end
            else begin
                case (scancode)
                    W: key[1] <= release_waiting;
                    A: key[3] <= release_waiting;
                    S: key[0] <= release_waiting;
                    D: key[2] <= release_waiting;
                endcase
                release_waiting <= 1'b0;
            end
        end
    end
endmodule

// syncronizer, implemented as two FFs in series
module sync(D, Resetn, Clock, Q);
    input wire D;
    input wire Resetn, Clock;
    output reg Q;

    reg Qi; // internal node

    always @(posedge Clock)
        if (Resetn == 0) begin
            Qi <= 1'b1;
            Q <= 1'b1;
        end
        else begin
            Qi <= D;
            Q <= Qi;
        end
endmodule