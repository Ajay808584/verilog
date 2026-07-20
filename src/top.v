module top(

input clk,
input rst,
input start,

input [7:0] a11,a12,a21,a22,
input [7:0] b11,b12,b21,b22,

output [15:0] c11,c12,c21,c22,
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

// Matrix Multiplier
matrix_multiplier MM(

.clk(clk),
.rst(rst),

.a11(a11),
.a12(a12),
.a21(a21),
.a22(a22),

.b11(b11),
.b12(b12),
.b21(b21),
.b22(b22),

.c11(c11),
.c12(c12),
.c21(c21),
.c22(c22)

);

endmodule
