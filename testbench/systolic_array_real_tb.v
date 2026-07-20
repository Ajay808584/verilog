`timescale 1ns/1ps

module systolic_array_real_tb;

reg clk;
reg rst;

reg [7:0] a0;
reg [7:0] a1;
reg [7:0] b0;
reg [7:0] b1;

wire [15:0] c00;
wire [15:0] c01;
wire [15:0] c10;
wire [15:0] c11;

// Instantiate DUT
systolic_array_real uut(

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

// Clock generation
always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    a0 = 0;
    a1 = 0;
    b0 = 0;
    b1 = 0;

    $dumpfile("systolic_array_real.vcd");
    $dumpvars(0, systolic_array_real_tb);

    // Reset
    #10;
    rst = 0;

    // Apply inputs
    a0 = 2;
    a1 = 3;

    b0 = 4;
    b1 = 5;

    // Wait a few clock cycles
    #50;

    $display("---------------------------");
    $display("Systolic Array Output");
    $display("---------------------------");
    $display("c00 = %d", c00);
    $display("c01 = %d", c01);
    $display("c10 = %d", c10);
    $display("c11 = %d", c11);

    $finish;

end

endmodule
