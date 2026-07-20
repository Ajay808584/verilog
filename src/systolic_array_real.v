module systolic_array_real(

input clk,
input rst,

input [7:0] a0,
input [7:0] a1,

input [7:0] b0,
input [7:0] b1,

output [15:0] c00,
output [15:0] c01,
output [15:0] c10,
output [15:0] c11

);

wire [7:0] a_wire0,a_wire1;
wire [7:0] b_wire0,b_wire1;

// PE0
pe PE0(
.clk(clk),
.rst(rst),
.a_in(a0),
.b_in(b0),
.a_out(a_wire0),
.b_out(b_wire0),
.sum(c00)
);

// PE1
pe PE1(
.clk(clk),
.rst(rst),
.a_in(a_wire0),
.b_in(b1),
.a_out(),
.b_out(b_wire1),
.sum(c01)
);

// PE2
pe PE2(
.clk(clk),
.rst(rst),
.a_in(a1),
.b_in(b_wire0),
.a_out(a_wire1),
.b_out(),
.sum(c10)
);

// PE3
pe PE3(
.clk(clk),
.rst(rst),
.a_in(a_wire1),
.b_in(b_wire1),
.a_out(),
.b_out(),
.sum(c11)
);

endmodule
