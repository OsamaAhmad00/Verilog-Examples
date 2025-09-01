`timescale 1ns / 1ps


module ClockDivider 
# (
    parameter STEP_WIDTH = 8, 
    parameter COUNTER_WIDTH = 28,
    parameter CLOCK_FREQ = 100_000_000
) (
    input in_clk,
    input[STEP_WIDTH - 1:0] step,
    output reg out_clk = 0
);

reg[COUNTER_WIDTH - 1:0] counter = 0;

localparam THRESHOLD = (CLOCK_FREQ / 2) - 1; 

always @ (posedge in_clk)
    if (counter >= THRESHOLD) begin
        counter <= 0;
        out_clk <= ~out_clk;
    end else counter = counter + step;

endmodule
