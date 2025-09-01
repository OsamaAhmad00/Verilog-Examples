`timescale 1ns / 1ps


module DebouncedSignal(
    input clk,
    input in_signal,
    output out_signal
);

reg ff1, ff2;

always @ (posedge clk) begin
    ff1 <= in_signal;
    ff2 <= ff1;
end

assign out_signal = ff1 & ~ff2;

endmodule
