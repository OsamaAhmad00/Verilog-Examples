`timescale 1ns / 1ps


module BinToBCD (
    input[7:0] in,
    output[11:0] out
);

wire[3:0] a1, a2, a3, a4, a5, a6, a7;

Add3 adder1({ 0, in[7:5] }, a1);
Add3 adder2({ a1[2:0], in[4] }, a2);
Add3 adder3({ a2[2:0], in[3] }, a3);
Add3 adder4({ a3[2:0], in[2] }, a4);
Add3 adder5({ a4[2:0], in[1] }, a5);
Add3 adder6({ 0, a1[3], a2[3], a3[3] }, a6);
Add3 adder7({ a6[2:0], a4[3] }, a7);

assign out = { 2'b00, a6[3], a7, a5, in[0] };

endmodule
