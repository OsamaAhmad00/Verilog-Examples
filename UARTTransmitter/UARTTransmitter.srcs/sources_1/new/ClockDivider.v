`timescale 1ns / 1ps


module ClockDivider # (
    parameter CLOCK_FREQ = 100_000_000,
    parameter DESIRED_FREQ = 9600,
    parameter COUNTER_WIDTH = 14
) (
    input rst,
    input in_clk,
    output reg out_clk = 1
);

localparam THRESHOLD = (CLOCK_FREQ / DESIRED_FREQ) / 2 - 1;

reg[COUNTER_WIDTH - 1:0] counter = 0;

always @ (posedge in_clk) begin
    if (rst == 1) begin
        counter <= 0;
        out_clk <= 1;
    end else begin
        if (counter == THRESHOLD) begin
            counter = 0;
            out_clk = ~out_clk;
        end else counter = counter + 1;
    end
end

endmodule
