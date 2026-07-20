`timescale 1ns/1ps

module pe_tb;

    reg clk;
    reg rst;
    reg [7:0] a;
    reg [7:0] b;

    wire [15:0] result;

    // Instantiate the Processing Element
    pe uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .result(result)
    );

    // Clock generation (10 ns period)
    always #5 clk = ~clk;

    initial begin

        // Initialize signals
        clk = 0;
        rst = 1;
        a = 0;
        b = 0;

        // Create waveform file
        $dumpfile("wave.vcd");
        $dumpvars(0, pe_tb);

        // Release reset
        #10 rst = 0;

        // Test 1
        a = 3;
        b = 4;
        #10;

        // Test 2
        a = 2;
        b = 5;
        #10;

        // Test 3
        a = 6;
        b = 2;
        #10;

        // Finish simulation
        $finish;

    end

endmodule
