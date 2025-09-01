`timescale 1ns / 1ps

module DFF(
    input clk,
    input rst,
    input D,
    output reg Q,
    output reg Qbar
);

always @ (posedge clk, posedge rst) begin
//    if (clk == 1) begin
    if (rst == 1) begin
        Q <= 0;
        Qbar <= 1;
    end else begin
        Q <= D;
        Qbar <= ~D;
    end
//    end
end

endmodule
