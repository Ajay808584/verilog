module memory(

    input clk,
    input we,                  // Write Enable
    input [3:0] addr,          // Memory Address
    input [7:0] data_in,       // Data to write
    output reg [7:0] data_out  // Data to read

);

reg [7:0] mem [0:15];          // 16 locations × 8 bits

// Write Operation
always @(posedge clk)
begin
    if (we)
        mem[addr] <= data_in;
end

// Read Operation
always @(*)
begin
    data_out = mem[addr];
end

endmodule
