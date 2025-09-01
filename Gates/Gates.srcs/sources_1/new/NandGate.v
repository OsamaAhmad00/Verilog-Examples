`timescale 1ns / 1ps

module NandGate(input a, input b, output out);
    assign out = ~(a & b);
endmodule