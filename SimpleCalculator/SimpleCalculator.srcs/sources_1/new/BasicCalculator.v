`timescale 1ns / 1ps


module BasicCalculator(
    input clk, rst,
    input[9:0] sw,
    output[7:0] led
);

wire [7:0] addition, subtraction, multiplication, division;

assign addition       = sw[3:0] + sw[7:4];
assign subtraction    = sw[3:0] - sw[7:4];
assign multiplication = sw[3:0] * sw[7:4];
assign division       = sw[3:0] / sw[7:4];

wire[7:0] s1 = {8{sw[8]}}, s2 = {8{sw[9]}};

assign led = 
    ~s1 & ~s2 & addition |
     s1 & ~s2 & subtraction |
    ~s1 &  s2 & multiplication |
     s1 &  s2 & division;

endmodule
