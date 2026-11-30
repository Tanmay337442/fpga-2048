// memory for cells blank and 2^1-2^11
module mem0(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/1.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem1(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/2.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem2(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/4.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem3(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/8.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem4(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/16.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem5(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/32.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem6(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/64.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem7(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/128.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem8(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/256.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem9(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/512.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem10(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/1024.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

module mem11(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 10;   // address bits
    parameter INIT_FILE = "./MIF/2048.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 1 << Mn,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

// grid background object
module grid_bg(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 17;   // address bits
    parameter INIT_FILE = "./MIF/grid_bg.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 76800,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

// win background object
module win_bg(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 17;   // address bits
    parameter INIT_FILE = "./MIF/win_bg.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 76800,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

// loss background object
module loss_bg(address, clock, q);
    parameter n = 9;    // memory width
    parameter Mn = 17;   // address bits
    parameter INIT_FILE = "./MIF/loss_bg.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 76800,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;
endmodule

//FOR SCORE:
//Memory Blocks for Digits 0-9:
module digit0(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit0_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit1(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit1_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit2(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit2_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit3(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit3_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit4(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit4_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit5(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit5_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit6(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit6_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit7(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit7_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit8(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit8_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module digit9(address, clock, q);
  parameter n = 9;    // memory width
    parameter Mn = 8;   // address bits
    parameter INIT_FILE = "./MIF/digit9_16_9.mif";

	input wire [Mn-1:0] address;
	input wire clock;
	output [n-1:0]  q;
	wire [n-1:0] sub_wire0;
	wire [n-1:0] q = sub_wire0[n-1:0];

	altsyncram	altsyncram_component (
				.address_a (address),
				.clock0 (clock),
				.q_a (sub_wire0),
				.aclr0 (1'b0),
				.aclr1 (1'b0),
				.address_b (1'b1),
				.addressstall_a (1'b0),
				.addressstall_b (1'b0),
				.byteena_a (1'b1),
				.byteena_b (1'b1),
				.clock1 (1'b1),
				.clocken0 (1'b1),
				.clocken1 (1'b1),
				.clocken2 (1'b1),
				.clocken3 (1'b1),
				.data_a ({n{1'b1}}),
				.data_b (1'b1),
				.eccstatus (),
				.q_b (),
				.rden_a (1'b1),
				.rden_b (1'b1),
				.wren_a (1'b0),
				.wren_b (1'b0));
	defparam
		altsyncram_component.address_aclr_a = "NONE",
		altsyncram_component.clock_enable_input_a = "BYPASS",
		altsyncram_component.clock_enable_output_a = "BYPASS",
		altsyncram_component.init_file = INIT_FILE,
		altsyncram_component.intended_device_family = "Cyclone V",
		altsyncram_component.lpm_hint = "ENABLE_RUNTIME_MOD=NO",
		altsyncram_component.lpm_type = "altsyncram",
		altsyncram_component.numwords_a = 256,
		altsyncram_component.operation_mode = "ROM",
		altsyncram_component.outdata_aclr_a = "NONE",
		altsyncram_component.outdata_reg_a = "UNREGISTERED",
		altsyncram_component.widthad_a = Mn,
		altsyncram_component.width_a = n,
		altsyncram_component.width_byteena_a = 1;

endmodule

module renderDigit(clk, resetn, go, digit_value, startX, startY, VGA_x, VGA_y, VGA_color, VGA_write, done);
		//VGA parameters
    parameter RESOLUTION = "320x240";
    parameter COLOR_DEPTH = 9;
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);

    //Inputs
    input clk, resetn, go;
    input [3:0] digit_value;

		//It is a coordinate on the VGA: (startX, startY)
    input [nX-1:0] startX;
    input [nY-1:0] startY;

    //Outputs
    output reg [nX-1:0] VGA_x;
    output reg [nY-1:0] VGA_y;
    output reg [COLOR_DEPTH-1:0] VGA_color;
    output reg VGA_write;
    output reg done;

    //Pixel counters for a 16x16 image
		//Count to (15, 15)
    reg [3:0] xcounter, ycounter;

    //Address of the current pixel in the digit image
    wire [7:0] addr;

    assign addr = {ycounter, xcounter};

    //Wires to store the pixel colours from each digit ROM
    wire [8:0] c0, c1, c2, c3, c4;
    wire [8:0] c5, c6, c7, c8, c9;

    //Instantiate the ten digits from memory
    digit0 d0(addr, clk, c0);
    digit1 d1(addr, clk, c1);
    digit2 d2(addr, clk, c2);
    digit3 d3(addr, clk, c3);
    digit4 d4(addr, clk, c4);
    digit5 d5(addr, clk, c5);
    digit6 d6(addr, clk, c6);
    digit7 d7(addr, clk, c7);
    digit8 d8(addr, clk, c8);
    digit9 d9(addr, clk, c9);

    //Based on what the digit value is (from 0-9) it will show the right image based on the color
    always @(*) begin
			case (digit_value)
				4'd0: VGA_color = c0;
				4'd1: VGA_color = c1;
				4'd2: VGA_color = c2;
				4'd3: VGA_color = c3;
				4'd4: VGA_color = c4;
				4'd5: VGA_color = c5;
				4'd6: VGA_color = c6;
				4'd7: VGA_color = c7;
				4'd8: VGA_color = c8;
				4'd9: VGA_color = c9;
				default: VGA_color = c0;
			endcase
    end

    //Draw the digit pixel by pixel
    always @(posedge clk) begin
			done <= 1'b0;
			//The startX and startY is the location for each of the 10 score digit locations
			//This will be provided when instantiating this module
			//xcounter and ycounter are 4 bits
			VGA_x <= startX + xcounter;
			VGA_y <= startY + ycounter;
			VGA_write <= go;
			if (!resetn) begin
				xcounter <= 4'd0;
				ycounter <= 4'd0;
				VGA_write <= 1'b0;
				done <= 1'b0;
			end

			else if (go) begin
				//Last pixel of the 16x16 image
				if (ycounter == 4'd15 && xcounter == 4'd15) begin
					done <= 1'b1;
					xcounter <= 4'd0;
					ycounter <= 4'd0;
				end

				//Move to the next row
				else if (xcounter == 4'd15) begin
					xcounter <= 4'd0;
					ycounter <= ycounter + 4'd1;
				end

				//Move to the next pixel
				else begin
					xcounter <= xcounter + 4'd1;
				end
			end
    end
endmodule


//Draw each digit one at a time, not all at once in renderScore
module renderScore(clk, resetn, go, BCDScore, VGA_x, VGA_y, VGA_color, VGA_write, done);
	//VGA parameters
    parameter RESOLUTION = "320x240";
    parameter COLOR_DEPTH = 9;
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);

    //The position of the score
		//Where the score appears on the screen
		//Starts drawing at horizontal pixel 160
		//Start drawing at vertical pixel 10
		//Starts at (160, 10)
		//Since it starts at 160, it will draw from X = 160 to X = 319 (16 x 10 = 160 pixels)	
    parameter leftX = 160;
    parameter topY = 10;

    //Inputs
    input clk, resetn, go;

		//The BCD score provided by the ScoreConversion Module
		//Each 4 bit clump is a decimal score
		//The 40 bits BCD represent a 10-digit decimal score
    input [39:0] BCDScore;

    // Outputs
    output [nX-1:0] VGA_x;
    output [nY-1:0] VGA_y;
    output [COLOR_DEPTH-1:0] VGA_color;
    output VGA_write;
    output reg done;

    //Store the score while drawing
		//To prevent the score from changing, we store BCDScore in score_stored
		//This will use the same score to produce the VGA output 
    reg [39:0] score_stored;

    //Keep track of which digit is being drawn
		//The "clump of 4" digits (0-9)
		//Ex. [39:36] is digit_index 0, [3:0] is digit_index 9
    reg [3:0] digit_index;
		
		//either 0 or 1
		//If 1, it will draw, if 0 it will not draw score
    reg drawing; 

    //Signals connecting to renderDigit
		//This is what tells renderDigit what the decimal value of current digit is
		//It also tells renderDigit the location of the starting X and starting Y coordinates for the current digit
    reg [3:0] digit_value;
    reg [nX-1:0] digit_startX;
    wire [nY-1:0] digit_startY;

		//digit_done will indicate if the current digit is finished rendering (generated by renderDigit)
    wire digit_done;
		//digit_go is like an enable that tells renderDigit to draw the current digit
    wire digit_go;

		//Decide if a digit is done being drawn and draw it if digit_go is 1
		//will only draw if drawing is 1 and digit_done is 0
    assign digit_go = drawing && !digit_done;

    //Calculate the position of the current digit
		//Set up the position of the start X and start Y
    always @(*) begin
			//Increments the starting position of X based on what digit index we are currently drawing
			case(digit_index)
				0: digit_startX = leftX;
				1: digit_startX = leftX + 16;
				2: digit_startX = leftX + 32;
				3: digit_startX = leftX + 48;
				4: digit_startX = leftX + 64;
				5: digit_startX = leftX + 80;
				6: digit_startX = leftX + 96;
				7: digit_startX = leftX + 112;
				8: digit_startX = leftX + 128;
				9: digit_startX = leftX + 144;
				default: digit_startX = leftX;
			endcase
		end

    assign digit_startY = topY;

    //Select the BCD digit to display
		//Selects which "clump of 4" to display based on digit_index
		//digit_value is the value it shows
    always @(*) begin
			case (digit_index)
				4'd0: digit_value = score_stored[39:36];
				4'd1: digit_value = score_stored[35:32];
				4'd2: digit_value = score_stored[31:28];
				4'd3: digit_value = score_stored[27:24];
				4'd4: digit_value = score_stored[23:20];
				4'd5: digit_value = score_stored[19:16];
				4'd6: digit_value = score_stored[15:12];
				4'd7: digit_value = score_stored[11:8];
				4'd8: digit_value = score_stored[7:4];
				4'd9: digit_value = score_stored[3:0];
				default: digit_value = 4'd0;
			endcase
    end

		//Instantiate renderDigit which is used to render a single digit
		//renderDigit --> displays a single digit, at the location specified
		//renderScore --> takes the entire score and tells renderDigit what to show and where
    //One renderDigit instance draws all ten digits
    renderDigit render_digit(clk, resetn, digit_go, digit_value, digit_startX, digit_startY, VGA_x, VGA_y, VGA_color, VGA_write, digit_done);

    //Drawing
    always @(posedge clk) begin
			done <= 1'b0;

			//Sets drawing to 0
			//CLears the stored score
			if (!resetn) begin
				drawing <= 1'b0;
				digit_index <= 4'd0;
				score_stored <= 40'd0;
			end

			//When go is 1 and we aren't drawing something already
			//Sets drawing to 1
			//Start drawing the score
			//Saves the present score
			else if (go && !drawing) begin
				drawing <= 1'b1;
				digit_index <= 4'd0;
				score_stored <= BCDScore;
			end

			//Digit finished drawing when digit_done is 1 (which is sent by renderDigit)
			//Current digit has finished drawing
			else if (drawing && digit_done) begin
				//All ten digits have been drawn
				//Checking if the digit_index reached the max (9, as the BCDScore only can be 10 digits)
				//If it was reached, then all the digits were drawn and the score is finished
				if (digit_index == 4'd9) begin
					drawing <= 1'b0;
					digit_index <= 4'd0;
					done <= 1'b1;
				end

				//Move to the next digit only if we haven't reached the end of the index yet
				//ie. if digit_index is less than 9, we still have other digits to render
				else begin
					digit_index <= digit_index + 4'd1;
				end
			end
    end
endmodule

module render_bg(clk, resetn, go, state, VGA_x, VGA_y, VGA_color, VGA_write, done);
	// parameters from object
	parameter RESOLUTION = "320x240"; // "640x480" "320x240" "160x120"
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);
    parameter COLOR_DEPTH = 9;

	// inputs and outputs
	input clk, resetn, go;
	input [1:0] state;
	output reg [nX-1:0] VGA_x;                 // for syncing with object memory
	output reg [nY-1:0] VGA_y;                 // for syncing with object memory
	output reg [COLOR_DEPTH-1:0] VGA_color;    // used to draw pixels
    output reg VGA_write;                      // pixel write control
    output reg done;

	reg [nX-1:0] xcounter; // 319 is 100111111
	reg [nY-1:0] ycounter; // 239 is 11101111

	reg [16:0] addr; // address of pixel in current memory object

	wire [8:0] qgrid, qwin, qloss;
	reg [8:0] qstate;
	grid_bg grid(addr, clk, qgrid);
	win_bg win(addr, clk, qwin);
	loss_bg loss(addr, clk, qloss);

	// need states to display grid, win, or loss screen
	parameter [1:0] INIT = 2'b00, PLAYING = 2'b01, WIN = 2'b10, LOSS = 2'b11;

	always @(*) begin
		qstate = 9'd0;
		case (state)
			INIT: begin
				qstate = qgrid;
			end
			PLAYING: begin
				qstate = qgrid;
			end
			WIN: begin
				qstate = qwin;
			end
			LOSS: begin
				qstate = qloss;
			end
		endcase
		VGA_color = qstate;
	end

	// update counters to draw background pixel by pixel
	always @(posedge clk) begin
		done <= 1'b0;
		VGA_x <= xcounter;
		VGA_y <= ycounter;
		VGA_write <= go;
		if (!resetn) begin
			xcounter <= 9'd0;
			ycounter <= 8'd0;
			addr <= 17'd0;
			VGA_write <= 1'b0;
		end
		else if (go) begin
			done <= 1'b0;
			if (ycounter == 8'd239 && xcounter == 9'd319) begin
				done <= 1'b1;
				xcounter <= 9'd0;
				ycounter <= 8'd0;
				addr <= 17'd0;
			end
			// count up across row then move to next row
			else if (xcounter == 9'd319) begin
				xcounter <= 9'd0;
				ycounter <= ycounter + 8'd1;
				addr <= addr + 17'b1;
			end
			else begin
				xcounter <= xcounter + 9'd1;
				addr <= addr + 17'b1;
			end
		end
	end
endmodule

// render single cell on grid
module render_cell(clk, resetn, go, cell_num, row, col, VGA_x, VGA_y, VGA_color, VGA_write, done);
	// parameters from object
	parameter RESOLUTION = "320x240"; // "640x480" "320x240" "160x120"
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);
    parameter COLOR_DEPTH = 9;
	
	// constants for coords
	parameter leftX = 92;
	parameter topY = 52;
	parameter shiftX = 35;
	parameter shiftY = 35;

	// inputs and outputs
	input clk, resetn, go;
	input [3:0] cell_num;
	input [1:0] row, col;
	output reg [nX-1:0] VGA_x;                 // for syncing with object memory
	output reg [nY-1:0] VGA_y;                 // for syncing with object memory
	output reg [COLOR_DEPTH-1:0] VGA_color;    // used to draw pixels
    output reg VGA_write;                      // pixel write control
    output reg done;                            // done drawing cycle

	// set top left corner position of cell to draw
	wire [nX-1:0] startX;
	wire [nY-1:0] startY;
	assign startX = leftX + col * shiftX;
	assign startY = topY + row * shiftY;

	reg [4:0] xcounter, ycounter; // 5 bits since 2^5 = 32

	wire [9:0] addr; // address of pixel in current memory object
	assign addr = {ycounter, xcounter};

	// wires to store pixel colours
	wire [8:0] c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11;

	// set colours of current pixel for each memory object
	mem0 m0(addr, clk, c0);
	mem1 m1(addr, clk, c1);
	mem2 m2(addr, clk, c2);
	mem3 m3(addr, clk, c3);
	mem4 m4(addr, clk, c4);
	mem5 m5(addr, clk, c5);
	mem6 m6(addr, clk, c6);
	mem7 m7(addr, clk, c7);
	mem8 m8(addr, clk, c8);
	mem9 m9(addr, clk, c9);
	mem10 m10(addr, clk, c10);
	mem11 m11(addr, clk, c11);

	// states for cells
	parameter [3:0] A = 4'd0, B = 4'd1, C = 4'd2, D = 4'd3, E = 4'd4, F = 4'd5, G = 4'd6,
					H = 4'd7, I = 4'd8, J = 4'd9, K = 4'd10, L = 4'd11;
	
	// cases for numbers
    always @ (*) begin
        case (cell_num)
            // states for cells
			A: VGA_color = c0;
			B: VGA_color = c1;
			C: VGA_color = c2;
			D: VGA_color = c3;
			E: VGA_color = c4;
			F: VGA_color = c5;
			G: VGA_color = c6;
			H: VGA_color = c7;
			I: VGA_color = c8;
			J: VGA_color = c9;
			K: VGA_color = c10;
			L: VGA_color = c11;
			default: VGA_color = c0;
        endcase
    end

	always @(posedge clk) begin
		done <= 1'b0;
		VGA_x <= startX + xcounter;
		VGA_y <= startY + ycounter;
		VGA_write <= go;
		if (!resetn) begin
			xcounter <= 5'b00000;
			ycounter <= 5'b00000;
			VGA_write <= 1'b0;
		end
		else if (go) begin
			done <= 1'b0;
			// count up across row then move to next row
			if (ycounter == 5'd31 && xcounter == 5'd31) begin
				done <= 1'b1;
				xcounter <= 5'b00000;
				ycounter <= 5'b00000;
			end
			else if (xcounter == 5'd31) begin
				xcounter <= 5'b00000;
				ycounter <= ycounter + 5'b00001;
			end
			else begin
				xcounter <= xcounter + 5'b00001;
			end
		end
	end
endmodule

module render_grid(clk, resetn, go, grid_in, VGA_x, VGA_y, VGA_color, VGA_write, done);
	// parameters from object
	parameter RESOLUTION = "320x240"; // "640x480" "320x240" "160x120"
    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);
    parameter COLOR_DEPTH = 9;

	// inputs and outputs
	input clk, resetn, go;
	input [63:0] grid_in;
	output [nX-1:0] VGA_x;                 // for syncing with object memory
	output [nY-1:0] VGA_y;                 // for syncing with object memory
	output [COLOR_DEPTH-1:0] VGA_color;    // used to draw pixels
    output VGA_write;                      // pixel write control
    output reg done;                            // done drawing cycle

	// cell positions
	parameter [3:0] A = 4'd0, B = 4'd1, C = 4'd2, D = 4'd3, E = 4'd4, F = 4'd5, G = 4'd6,
					H = 4'd7, I = 4'd8, J = 4'd9, K = 4'd10, L = 4'd11, M = 4'd12, N = 4'd13,
					O = 4'd14, P = 4'd15;

	reg drawing;
	reg [3:0] cell_num;
	wire cell_done;
	wire cell_go = drawing && !cell_done;
	reg [1:0] xcounter, ycounter;
	wire [3:0] position = {ycounter, xcounter};

	render_cell rendercell(clk, resetn, cell_go, cell_num, ycounter, xcounter, VGA_x, VGA_y, VGA_color, VGA_write, cell_done);

	// cases for numbers
    always @(*) begin
        case (position)
            // states for cells
			A: cell_num = grid_in[63:60];
			B: cell_num = grid_in[59:56];
			C: cell_num = grid_in[55:52];
			D: cell_num = grid_in[51:48];
			E: cell_num = grid_in[47:44];
			F: cell_num = grid_in[43:40];
			G: cell_num = grid_in[39:36];
			H: cell_num = grid_in[35:32];
			I: cell_num = grid_in[31:28];
			J: cell_num = grid_in[27:24];
			K: cell_num = grid_in[23:20];
			L: cell_num = grid_in[19:16];
			M: cell_num = grid_in[15:12];
			N: cell_num = grid_in[11:8];
			O: cell_num = grid_in[7:4];
			P: cell_num = grid_in[3:0];
			default: cell_num = 4'b0000;
        endcase
    end

	always @(posedge clk) begin
		done <= 1'b0;
		if (!resetn) begin
			drawing <= 1'b0;
			xcounter <= 2'b00;
			ycounter <= 2'b00;
		end
		else if (go && !drawing) begin
			drawing <= 1'b1;
			xcounter <= 2'b00;
			ycounter <= 2'b00;
		end
		else if (drawing && cell_done) begin
			// count up across row then move to next row
			if (ycounter == 2'b11 && xcounter == 2'b11) begin
				drawing <= 1'b0;
				done <= 1'b1;
				xcounter <= 2'b00;
				ycounter <= 2'b00;
			end
			else if (xcounter == 2'b11) begin
				xcounter <= 2'b00;
				ycounter <= ycounter + 2'b01;
			end
			else begin
				xcounter <= xcounter + 2'b01;
			end
		end
	end
endmodule

module render(clk, resetn, grid_in, state, BCDScore, VGA_x, VGA_y, VGA_color, VGA_write);
    input clk, resetn;
    input [63:0] grid_in;
    input [1:0] state;
	 input [39:0] BCDScore;

	parameter RESOLUTION = "320x240"; // "640x480" "320x240" "160x120"
    parameter COLOR_DEPTH = 9; // 9 6 3

    // specify the number of bits needed for an X (column) pixel coordinate on the VGA display
    parameter nX = (RESOLUTION == "640x480") ? 10 : ((RESOLUTION == "320x240") ? 9 : 8);
    // specify the number of bits needed for a Y (row) pixel coordinate on the VGA display
    parameter nY = (RESOLUTION == "640x480") ? 9 : ((RESOLUTION == "320x240") ? 8 : 7);  

	// The four signals below are used in demos that actively draw pixels on top of the 
    // background MIF. In this example, only the background is drawn, so these signals are 
    // just used as placeholders in this very simple example.
    output reg [nX-1:0] VGA_x;                 // for syncing with object memory
	output reg [nY-1:0] VGA_y;                 // for syncing with object memory
	output reg [COLOR_DEPTH-1:0] VGA_color;    // used to draw pixels
    output reg VGA_write;                      // pixel write control

	// need 3 FSM states for DRAWING_DONE, DRAWING_BG, or DRAWING_GRID
	parameter [1:0] DRAWING_DONE = 2'b00, DRAWING_BG = 2'b01, DRAWING_GRID = 2'b10, DRAWING_SCORE = 2'b11;

	wire bg_done, grid_done, score_done, bg_write, grid_write, score_write;
	wire [nX-1:0] bg_x, grid_x, score_x;
	wire [nY-1:0] bg_y, grid_y, score_y;
	wire [COLOR_DEPTH-1:0] bg_color, grid_color, score_color;
	reg [1:0] drawing;
	wire bg_go = (drawing == DRAWING_BG) && !bg_done;
	wire grid_go = (drawing == DRAWING_GRID) && !grid_done;
	wire score_go = (drawing == DRAWING_SCORE) && !score_done;

	reg [63:0] display_grid;
	reg [1:0] display_state;

	render_bg renderbg(clk, resetn, bg_go, display_state, bg_x, bg_y, bg_color, bg_write, bg_done);
	render_grid rendergrid(clk, resetn, grid_go, display_grid, grid_x, grid_y, grid_color, grid_write, grid_done);
	renderScore renderscore(clk, resetn, score_go, BCDScore, score_x, score_y, score_color, score_write, score_done);

	always @(*) begin
		VGA_x = bg_x;
		VGA_y = bg_y;
		VGA_color = bg_color;
		VGA_write = 1'b0;
		case (drawing)
			// rendering complete
			DRAWING_DONE: begin
				VGA_write = 1'b0;
			end
			// render background
			DRAWING_BG: begin
				VGA_x = bg_x;
				VGA_y = bg_y;
				VGA_color = bg_color;
				VGA_write = bg_write;
			end
			// render grid
			DRAWING_GRID: begin
				VGA_x = grid_x;
				VGA_y = grid_y;
				VGA_color = grid_color;
				VGA_write = grid_write;
			end
			DRAWING_SCORE: begin
				VGA_x = score_x;
				VGA_y = score_y;
				VGA_color = score_color;
				VGA_write = score_write;
			end
		endcase
	end

	// need FSM to display grid, win, or loss state
	parameter [1:0] INIT = 2'b00, PLAYING = 2'b01, WIN = 2'b10, LOSS = 2'b11;
	always @(posedge clk) begin
		if (!resetn) begin
			drawing <= DRAWING_BG;
			display_state <= INIT;
			display_grid <= grid_in;
		end
		else begin
			case (drawing)
				DRAWING_DONE: begin
					// if drawing is done but the state changes then we need to draw the new background
					if (state != display_state && state != PLAYING) begin
						display_state <= state;
						drawing <= DRAWING_BG;
					end
					// if the state matches the display state the grid could have still changed in
					// the init or playing state
					else begin
						case (state)
							INIT: begin
								if (grid_in != display_grid) begin
									display_grid <= grid_in;
									drawing <= DRAWING_GRID;
								end
							end
							PLAYING: begin
								if (grid_in != display_grid) begin
									display_grid <= grid_in;
									drawing <= DRAWING_GRID;
								end
							end
							WIN: begin
								// don't need to do anything if the game is won because it would have moved to
								// DRAWING_BG already
							end
							LOSS: begin
								// don't need to do anything if the game is lost because it would have moved to
								// DRAWING_BG already
							end
						endcase
					end
				end
				// render background
				DRAWING_BG: begin
					// once the background is done drawing
					if (bg_done) begin
						case (state)
							// draw the grid once the background is done loading
							INIT: begin
								display_grid <= grid_in;
								drawing <= DRAWING_GRID;
							end
							PLAYING: begin
								display_grid <= grid_in;
								drawing <= DRAWING_GRID;
							end
							WIN: begin
								// if the game is won after drawing the background
								// move to DRAWING_DONE which will draw the win screen
								drawing <= DRAWING_DONE;
							end
							LOSS: begin
								// if the game is lost after drawing the background
								// move to DRAWING_DONE which will draw the loss screen
								drawing <= DRAWING_DONE;
							end
						endcase
					end
				end
				// render grid
				DRAWING_GRID: begin
					if (grid_done) begin
						drawing <= DRAWING_SCORE;
					end
				end
				//render Score
				DRAWING_SCORE: begin
					if (score_done) begin
						drawing <= DRAWING_DONE;
					end
				end
				default: drawing <= DRAWING_BG;
			endcase
		end
	end
endmodule

/*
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

	assign color = 0;
    assign X = 0;
    assign Y = 0;
    assign write = 0;

	// display the color depth
    assign LEDR[3:0] = (COLOR_DEPTH == 9) ? 4'b1001 : ((COLOR_DEPTH == 6) ? 4'b0110 : 4'b0011);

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
		defparam VGA.RESOLUTION = RESOLUTION;
        // choose background image according to resolution and color depth
		defparam VGA.BACKGROUND_IMAGE = 
            (RESOLUTION == "640x480") ?
                ((COLOR_DEPTH == 9) ? "./MIF/bmp_640_9.mif" :
                ((COLOR_DEPTH == 6) ? "./MIF/bmp_640_6.mif" :
                "./MIF/bmp_640_3.mif")) : 
            ((RESOLUTION == "320x240") ?
                ((COLOR_DEPTH == 9) ? "./MIF/bmp_320_9.mif" :
                ((COLOR_DEPTH == 6) ? "./MIF/bmp_320_6.mif" :
                "./MIF/bmp_320_3.mif")) : 
                    // 160x120
                    ((COLOR_DEPTH == 9) ? "./MIF/bmp_160_9.mif" :
                    ((COLOR_DEPTH == 6) ? "./MIF/bmp_160_6.mif" :
                    "./MIF/bmp_160_3.mif")));
		defparam VGA.COLOR_DEPTH = COLOR_DEPTH;
*/