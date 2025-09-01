`timescale 1ns / 1ps


module Add3(
    input[3:0] in,
    output[3:0] out
);

// TODO Fix number if greater than 9?
assign out = (in >= 4'd5) ? in + 4'd3 : in;

endmodule

