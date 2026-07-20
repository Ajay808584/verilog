`timescale 1ns/1ps

module controller_tb;

reg clk;
reg rst;
reg start;

wire loadA;
wire loadB;
wire compute;
wire done;

// Instantiate Controller
controller uut(

    .clk(clk),
    .rst(rst),
    .start(start),

    .loadA(loadA),
    .loadB(loadB),
    .compute(compute),
    .done(done)

);

// Clock Generation
always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;
    start = 0;

    // Generate waveform
    $dumpfile("controller.vcd");
    $dumpvars(0, controller_tb);

    // Release reset
    #10;
    rst = 0;

    // Start the controller
    #10;
    start = 1;

    // Keep start high for one clock
    #10;
    start = 0;

    // Wait for FSM to complete
    #60;

    $finish;

end

endmodule
