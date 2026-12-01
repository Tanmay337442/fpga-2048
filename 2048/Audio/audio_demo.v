/*
This is a simple demo to read from a .mif memory file converted from .wav audio.

A single RAM consists of 2^16 = 65536 words, each word at most 32 bit wide.

Typical .wav files have 16-bit right channel and left channel data.

Python file wav_to_mif.py is provided to convert .wav file to .mif files.
Before conversion, convert .wav into either 48kHz or 24kHz using any converter.
Options (comment/uncomment blocks of this file):
	1. use 16-bit words, interleaving L, R, L, R (not recommended)
		a. 2^15 samples, default 48kHz, ~0.68 seconds
		b. 2^15 samples, down sample 24kHz, ~1.37 seconds
	2. use 32-bit words, L on upper 16 bits, R on lower 16 bits
		a. 2^16 samples, default 48kHz, ~1.37 seconds
		b. 2^16 samples, down sample 24kHz, ~2.7 seconds
	3. use 32-bit words, only storing L, 2 samples per word (compressed)
		a. 2^17 samples, default 48kHz, ~2.7 seconds
		b. 2^17 samples, down sample 24kHz, ~5.5 seconds (this file)

Generating .mifs for the options:
	1. python .\wav_to_mif.py .\intel-sound-logo_resampled.wav intel-sound-logo.mif 
	2. python .\wav_to_mif.py .\intel-sound-logo_resampled.wav intel-sound-logo.mif --pack32
	3. python .\wav_to_mif.py .\intel-sound-logo_downsampled.wav intel-sound-logo.mif --pack32 --double-left
*/


module audio_demo (
	// Inputs
	CLOCK_50,
	valid_trigger,

	AUD_ADCDAT,

	// Bidirectionals
	AUD_BCLK,
	AUD_ADCLRCK,
	AUD_DACLRCK,

	FPGA_I2C_SDAT,

	// Outputs
	AUD_XCK,
	AUD_DACDAT,

	FPGA_I2C_SCLK
);

/*****************************************************************************
 *                           Parameter Declarations                          *
 *****************************************************************************/


/*****************************************************************************
 *                             Port Declarations                             *
 *****************************************************************************/
// Inputs
input				CLOCK_50;
input		[1:0] valid_trigger;

input				AUD_ADCDAT;

// Bidirectionals
inout				AUD_BCLK;
inout				AUD_ADCLRCK;
inout				AUD_DACLRCK;

inout				FPGA_I2C_SDAT;

// Outputs
output				AUD_XCK;
output				AUD_DACDAT;

output				FPGA_I2C_SCLK;

/*****************************************************************************
 *                 Internal Wires and Registers Declarations                 *
 *****************************************************************************/
// Internal Wires
wire				audio_in_available;
reg		[31:0]	left_channel_audio_in;
reg		[31:0]	right_channel_audio_in;
wire				read_audio_in;

wire				audio_out_allowed;
wire		[31:0]	left_channel_audio_out;
wire		[31:0]	right_channel_audio_out;
reg				write_audio_out;

wire     [31:0] q_data;

// Internal Registers

wire reset;
reg playback;
reg [13:0] addr_cnt; //Changed to 14 bits since we don't have a 16 bit counter anymore, just a 14 bit counter
reg is_lower;
reg delay; // down sampling to 24k

reg enable;

// State Machine Registers

/*****************************************************************************
 *                         Finite State Machine(s)                           *
 *****************************************************************************/


/*****************************************************************************
 *                             Sequential Logic                              *
 *****************************************************************************/

//trigger_d is storing the value of valid_trigger[1] on every rising edge
//This ensures if valid_trigger is held for longer, it wont cause an error where it plays while still thinking it should start from the beginning
reg trigger_d;
always @(posedge CLOCK_50) begin
    if (reset)
      trigger_d <= 1'b0;
    else
      trigger_d <= valid_trigger[1];
end
wire start_play = valid_trigger[1] && !trigger_d;

always @(posedge CLOCK_50)
	if (reset) begin
		addr_cnt <= 14'b0;
		write_audio_out <= 1'b0;
		playback <= 1'b0;
	end else if (start_play) begin
		playback <= 1'b1;
		addr_cnt <= 14'b0;
		write_audio_out <= 1'b0;
	end else if (audio_out_allowed && playback) begin
		if (enable)
			addr_cnt <= addr_cnt + 1;
		write_audio_out <= 1'b1;

		//This was changed to 14'd12301 because the words in the sound file is 12301
		if (addr_cnt == 14'd12301 && enable) begin
			playback <= 1'b0;
			write_audio_out <= 1'b0;
		end
	end

assign reset = valid_trigger[0];

/****32bit, L Only, Down Sampled****/

always @(posedge CLOCK_50) begin
	if (reset || start_play) begin
		enable <= 1'b0;
		is_lower <= 1'b0;
		delay <= 1'b0;
	end else if (audio_out_allowed && playback) begin
		if (delay && is_lower) begin
			enable <= 1'b1;
			delay <= 1'b0;
		end else if (delay) begin
			enable <= 1'b0;
		end else if (is_lower) begin
			delay <= ~delay;
			enable <= 1'b0;
		end else begin
			enable <= 1'b0;
		end
		is_lower <= ~is_lower;
	end
end

assign left_channel_audio_out	= (is_lower) ? {q_data[15:0], 16'b0} : {q_data[31:16], 16'b0};
assign right_channel_audio_out	= (is_lower) ? {q_data[15:0], 16'b0} : {q_data[31:16], 16'b0};


/****32bit, L Only, Default rate****/
/*
always @(posedge CLOCK_50) begin
	if (reset) begin
		enable <= 1'b0;
		is_lower <= 1'b0;
	end else if (audio_out_allowed && playback) begin
		if (is_lower) begin
			enable <= 1'b1;
		end else begin
			enable <= 1'b0;
		end
		is_lower <= ~is_lower;
	end
end

assign left_channel_audio_out	= (is_lower) ? {q_data[15:0], 16'b0} : {q_data[31:16], 16'b0};
assign right_channel_audio_out	= (is_lower) ? {q_data[15:0], 16'b0} : {q_data[31:16], 16'b0};
*/

/****32bit, L R, Down sampled****/
/*
always @(posedge CLOCK_50) begin
	if (reset) begin
		enable <= 1'b0;
		delay <= 1'b0;
	end else if (audio_out_allowed && playback) begin
		if (delay) begin
			enable <= 1'b1;
		end else begin
			enable <= 1'b0;
		end
		delay <= ~delay;
	end
end

assign left_channel_audio_out	= {q_data[31:16], 16'b0};
assign right_channel_audio_out = {q_data[15:0], 16'b0};
*/

/****32bit, L R, Default rate****/
/*
always @(posedge CLOCK_50) begin
	if (reset) begin
		enable <= 1'b0;
	end else if (audio_out_allowed && playback) begin
		enable <= 1'b1;
	end
end

assign left_channel_audio_out	= {q_data[31:16], 16'b0};
assign right_channel_audio_out = {q_data[15:0], 16'b0};
*/

/*****************************************************************************
 *                              Internal Modules                             *
 *****************************************************************************/


//Instantiate the audio file for the move sound instead of intel sound
//Check Audio.v which has the module Audio
Audio	Audio_inst (
.address ( addr_cnt ),
.clock ( CLOCK_50 ),
.data (  ),
.wren ( 1'b0 ),
.q ( q_data )
);

 
Audio_Controller Audio_Controller (
	// Inputs
	.CLOCK_50						(CLOCK_50),
	.reset						(valid_trigger[0]),

	.clear_audio_in_memory		(1'b0),
	.read_audio_in				(1'b0),
	
	.clear_audio_out_memory		(start_play),
	.left_channel_audio_out		(left_channel_audio_out),
	.right_channel_audio_out	(right_channel_audio_out),
	.write_audio_out			(write_audio_out),

	.AUD_ADCDAT					(AUD_ADCDAT),

	// Bidirectionals
	.AUD_BCLK					(AUD_BCLK),
	.AUD_ADCLRCK				(AUD_ADCLRCK),
	.AUD_DACLRCK				(AUD_DACLRCK),


	// Outputs
	.audio_in_available			(audio_in_available),
	.left_channel_audio_in		(),
	.right_channel_audio_in		(),

	.audio_out_allowed			(audio_out_allowed),

	.AUD_XCK					(AUD_XCK),
	.AUD_DACDAT					(AUD_DACDAT)

);

avconf #(.USE_MIC_INPUT(1)) avc (
	.FPGA_I2C_SCLK					(FPGA_I2C_SCLK),
	.FPGA_I2C_SDAT					(FPGA_I2C_SDAT),
	.CLOCK_50					(CLOCK_50),
	.reset						(valid_trigger[0])
);

endmodule

