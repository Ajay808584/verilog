`timescale 1ns/1ps

module top_tb;

reg clk;
reg rst;
reg start;

reg [7:0] a11,a12,a21,a22;
reg [7:0] b11,b12,b21,b22;

wire [15:0] c11,c12,c21,c22;
wire done;

// Instantiate Top Module
top uut(

    .clk(clk),
    .rst(rst),
    .start(start),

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
    .c22(c22),

    .done(done)

);

// Clock Generation
always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;
    start = 0;

    a11 = 0;
    a12 = 0;
    a21 = 0;
    a22 = 0;

    b11 = 0;
    b12 = 0;
    b21 = 0;
    b22 = 0;

    $dumpfile("top.vcd");
    $dumpvars(0, top_tb);

    // Reset
    #10;
    rst = 0;

    // Load matrices
    a11 = 1;
    a12 = 2;
    a21 = 3;
    a22 = 4;

    b11 = 5;
    b12 = 6;
    b21 = 7;
    b22 = 8;

    // Start computation
    #10;
    start = 1;

    #10;
    start = 0;

    // Wait
    #60;

    $display("Output Matrix");
    $display("%d %d", c11, c12);
    $display("%d %d", c21, c22);

    $finish;

end

endmodule
