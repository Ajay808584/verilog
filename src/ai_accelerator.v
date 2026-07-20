module ai_accelerator(

input clk,
input rst,
input start,

input [7:0] a0,
input [7:0] a1,
input [7:0] b0,
input [7:0] b1,

output [15:0] c00,
output [15:0] c01,
output [15:0] c10,
output [15:0] c11,

output done

);

wire loadA;
wire loadB;
wire compute;

// Controller
controller CTRL(

.clk(clk),
.rst(rst),
.start(start),

.loadA(loadA),
.loadB(loadB),
.compute(compute),
.done(done)

);

// Systolic Array
systolic_array_real SA(

.clk(clk),
.rst(rst),

.a0(a0),
.a1(a1),

.b0(b0),
.b1(b1),

.c00(c00),
.c01(c01),
.c10(c10),
.c11(c11)

);

endmodule
