`timescale 1ns / 1ps


module ClockDivider # (
    parameter STEP_WIDTH = 8,
    parameter COUNTER_WIDTH = 28,
    parameter CLOCK_FREQ = 100_000_000
) (
    input in,
    input[STEP_WIDTH - 1:0] step,
    output reg out = 1
);

localparam THRESHOLD = (CLOCK_FREQ / 2) - 1;

reg[COUNTER_WIDTH - 1:0] counter = 0;

always @ (posedge in) begin
    if (counter >= THRESHOLD) begin
        counter = 0;
        out = ~out;
    end else counter = counter + step;
end

endmodule
