`timescale 1ns / 1ps

module OrGate(input a, input b, output out);
    assign out = a | b;
endmodule