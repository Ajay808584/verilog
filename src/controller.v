module controller(

input clk,
input rst,
input start,

output reg loadA,
output reg loadB,
output reg compute,
output reg done

);

parameter IDLE    = 3'b000;
parameter LOAD_A  = 3'b001;
parameter LOAD_B  = 3'b010;
parameter COMPUTE = 3'b011;
parameter DONE    = 3'b100;

reg [2:0] state;

always @(posedge clk or posedge rst)
begin

if(rst)
    state <= IDLE;

else
begin

case(state)

IDLE:
begin
    if(start)
        state <= LOAD_A;
end

LOAD_A:
begin
    state <= LOAD_B;
end

LOAD_B:
begin
    state <= COMPUTE;
end

COMPUTE:
begin
    state <= DONE;
end

DONE:
begin
    state <= IDLE;
end

endcase

end

end

always @(*)
begin

loadA   = 0;
loadB   = 0;
compute = 0;
done    = 0;

case(state)

IDLE:
begin
end

LOAD_A:
begin
loadA=1;
end

LOAD_B:
begin
loadB=1;
end

COMPUTE:
begin
compute=1;
end

DONE:
begin
done=1;
end

endcase

end

endmodule
