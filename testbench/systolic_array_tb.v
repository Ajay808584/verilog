`timescale 1ns/1ps

module systolic_array_tb;

reg clk;
reg rst;

reg [7:0] a0;
reg [7:0] a1;
reg [7:0] b0;
reg [7:0] b1;

wire [15:0] r1;
wire [15:0] r2;
wire [15:0] r3;
wire [15:0] r4;

// Instantiate the systolic array
systolic_array uut (
    .clk(clk),
    .rst(rst),
    .a0(a0),
    .a1(a1),
    .b0(b0),
    .b1(b1),
    .r1(r1),
    .r2(r2),
    .r3(r3),
    .r4(r4)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;

    a0 = 0;
    a1 = 0;
    b0 = 0;
    b1 = 0;

    $dumpfile("systolic.vcd");
    $dumpvars(0, systolic_array_tb);

    #10 rst = 0;

    // Test values
    a0 = 3;
    a1 = 2;

    b0 = 4;
    b1 = 5;

    #30;

    $finish;

end

endmodule
