`timescale 1ns / 1ps


module Decoder(
    input enable,
    input[1:0] in,
    output[3:0] out
);

reg[3:0] out_val;
always @ (*) case (in)
    2'b00: out_val <= 4'b0001;
    2'b01: out_val <= 4'b0010;
    2'b10: out_val <= 4'b0100;
    2'b11: out_val <= 4'b1000;
endcase

assign out = out_val & {4{enable}};

endmodule
