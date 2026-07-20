`timescale 1ns/1ps

module ai_accelerator_tb;

reg clk;
reg rst;
reg start;

reg [7:0] a0,a1;
reg [7:0] b0,b1;

wire [15:0] c00,c01,c10,c11;
wire done;

ai_accelerator uut(

.clk(clk),
.rst(rst),
.start(start),

.a0(a0),
.a1(a1),

.b0(b0),
.b1(b1),

.c00(c00),
.c01(c01),
.c10(c10),
.c11(c11),

.done(done)

);

always #5 clk = ~clk;

initial
begin

clk=0;
rst=1;
start=0;

a0=0;
a1=0;
b0=0;
b1=0;

$dumpfile("ai_accelerator.vcd");
$dumpvars(0,ai_accelerator_tb);

#10;
rst=0;

a0=2;
a1=3;
b0=4;
b1=5;

#10;
start=1;

#10;
start=0;

#100;

$display("C00=%d",c00);
$display("C01=%d",c01);
$display("C10=%d",c10);
$display("C11=%d",c11);

$finish;

end

endmodule
