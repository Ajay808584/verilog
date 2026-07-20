`timescale 1ns/1ps

module top_memory_tb;

reg clk;
reg rst;
reg start;

reg we;
reg [3:0] addr;
reg [7:0] data_in;

wire [15:0] c11;
wire [15:0] c12;
wire [15:0] c21;
wire [15:0] c22;
wire done;

// Instantiate Top Memory Module
top_memory uut (

    .clk(clk),
    .rst(rst),
    .start(start),

    .we(we),
    .addr(addr),
    .data_in(data_in),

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
    we = 0;
    addr = 0;
    data_in = 0;

    $dumpfile("top_memory.vcd");
    $dumpvars(0, top_memory_tb);

    // Reset
    #10;
    rst = 0;

    // -------------------------
    // Write Matrix Values
    // -------------------------

    we = 1;

    addr = 4'd0; data_in = 8'd1; #10;
    addr = 4'd1; data_in = 8'd2; #10;
    addr = 4'd2; data_in = 8'd3; #10;
    addr = 4'd3; data_in = 8'd4; #10;

    addr = 4'd4; data_in = 8'd5; #10;
    addr = 4'd5; data_in = 8'd6; #10;
    addr = 4'd6; data_in = 8'd7; #10;
    addr = 4'd7; data_in = 8'd8; #10;

    we = 0;

    // Start Controller
    #10;
    start = 1;

    #10;
    start = 0;

    // Wait
    #100;

    $display("------------------------");
    $display("AI Accelerator Output");
    $display("------------------------");

    $display("C11 = %d", c11);
    $display("C12 = %d", c12);
    $display("C21 = %d", c21);
    $display("C22 = %d", c22);

    $finish;

end

endmodule
