`timescale 1ns / 1ps


module SevenSeg4(
    input rst,
    input clk,
    input[7:0] in,
    output[6:0] seg,
    output[3:0] an
);

wire[11:0] bcd;
BinToBCD converter(in, bcd);

wire slow_clk;
ClockDivider #(.DESIRED_FREQ(512), .COUNTER_WIDTH(28)) div(0, clk, slow_clk);

wire[6:0] d1, d2, d3, d4;
SevenSeg units    (bcd[3:0] , d1);
SevenSeg tens     (bcd[7:4] , d2);
SevenSeg hundreds (bcd[11:8], d3);
SevenSeg thousands(4'b0     , d4);

reg[1:0] counter = 0;

always @ (posedge slow_clk) counter <= counter + 1;

assign an = // Active-low
    (counter == 0) ? 4'b1110 :
    (counter == 1) ? 4'b1101 :
    (counter == 2) ? 4'b1011 :
    (counter == 3) ? 4'b0111 :
                     4'b0000 ;  // Invalid;
assign seg = 
    (rst     == 1) ? d4 : // All zeros
    (counter == 0) ? d1 :
    (counter == 1) ? d2 :
    (counter == 2) ? d3 :
    (counter == 3) ? d4 :
                     7'b0101010;  // Invalid;

endmodule
