`timescale 1ns / 1ps


module Calc(
    input rst,
    input clk,
    input[15:0] sw,
    output[3:0] an,
    output[6:0] seg
);

wire[3:0] num1 = sw[3:0];
wire[3:0] num2 = sw[7:4];
wire[1:0] op = sw[9:8];
wire[5:0] clk_div = sw[15:10];

localparam SHIFT = 4;
wire slow_clk;
ClockDivider #(.STEP_WIDTH(6 + SHIFT)) div (clk, clk_div << SHIFT, slow_clk);

wire[7:0] result = 
    (op == 0) ? num1 + num2 :
    (op == 1) ? num1 - num2 :
    (op == 2) ? num1 * num2 :
    (op == 3) ? num1 / num2 :
                8'b11111111 ;  // Invalid
                
wire[11:0] bcd;
BinToBCD(result, bcd);

wire[6:0] d1_out, d2_out, d3_out, d4_out;
Digit digit1(bcd[3:0],  d1_out);
Digit digit2(bcd[7:4],  d2_out);
Digit digit3(bcd[11:8], d3_out);
Digit digit4(0, d4_out);  // This just remains 0

reg[1:0] counter = 0;

always @ (posedge slow_clk) counter = counter + 1;

wire[3:0] an_inv;
Decoder(counter, an_inv);
assign an = ~an_inv;  // Active-low

assign seg = 
    (counter == 0) ? d1_out :
    (counter == 1) ? d2_out :
    (counter == 2) ? d3_out :
    (counter == 3) ? d4_out :
                     0      ;  // Invalid, every segment is turned on
endmodule
