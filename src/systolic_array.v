module systolic_array(

    input clk,
    input rst,

    input [7:0] a0,
    input [7:0] a1,

    input [7:0] b0,
    input [7:0] b1,

    output [15:0] r1,
    output [15:0] r2,
    output [15:0] r3,
    output [15:0] r4

);

// Processing Element 1
pe PE1(
    .clk(clk),
    .rst(rst),
    .a(a0),
    .b(b0),
    .result(r1)
);

// Processing Element 2
pe PE2(
    .clk(clk),
    .rst(rst),
    .a(a0),
    .b(b1),
    .result(r2)
);

// Processing Element 3
pe PE3(
    .clk(clk),
    .rst(rst),
    .a(a1),
    .b(b0),
    .result(r3)
);

// Processing Element 4
pe PE4(
    .clk(clk),
    .rst(rst),
    .a(a1),
    .b(b1),
    .result(r4)
);

endmodule
