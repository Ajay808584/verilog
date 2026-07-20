module top_memory(

input clk,
input rst,
input start,

input we,
input [3:0] addr,
input [7:0] data_in,

output [15:0] c11,
output [15:0] c12,
output [15:0] c21,
output [15:0] c22,
output done

);

wire loadA;
wire loadB;
wire compute;

wire [7:0] mem_out;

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

// Memory
memory MEM(

.clk(clk),
.we(we),
.addr(addr),
.data_in(data_in),
.data_out(mem_out)

);

// Matrix Multiplier
matrix_multiplier MM(

.clk(clk),
.rst(rst),

.a11(mem_out),
.a12(mem_out),
.a21(mem_out),
.a22(mem_out),

.b11(mem_out),
.b12(mem_out),
.b21(mem_out),
.b22(mem_out),

.c11(c11),
.c12(c12),
.c21(c21),
.c22(c22)

);

endmodule
