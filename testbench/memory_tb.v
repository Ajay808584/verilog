`timescale 1ns/1ps

module memory_tb;

reg clk;
reg we;
reg [3:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;

memory uut(

    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)

);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    $dumpfile("memory.vcd");
    $dumpvars(0, memory_tb);

    // Write 10 to address 0
    #10;
    we = 1;
    addr = 4'd0;
    data_in = 8'd10;

    // Write 20 to address 1
    #10;
    addr = 4'd1;
    data_in = 8'd20;

    // Stop writing
    #10;
    we = 0;

    // Read address 0
    addr = 4'd0;

    #10;

    // Read address 1
    addr = 4'd1;

    #10;

    $finish;

end

endmodule
