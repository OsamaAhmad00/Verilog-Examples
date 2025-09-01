`timescale 1ns / 1ps


module Top(
    input clk,
    input btnU,
    input btnD,
    input[7:0] sw,
    output[6:0] seg,
    output[3:0] an,
    output RsTx
);

wire slow_clk;
ClockDivider div1(btnD, clk, slow_clk);

wire transmit;
DebouncedSignal ds(slow_clk, btnU, transmit);

Transmitter transmitter(btnD, slow_clk, sw, transmit, RsTx);

SevenSeg4 ss(btnD, clk, sw, seg, an);
    
endmodule
