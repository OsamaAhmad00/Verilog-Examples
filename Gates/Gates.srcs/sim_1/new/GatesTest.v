`timescale 1ns / 1ps

module GatesTest(    
    output not_out,
    output and_out, 
    output or_out, 
    output nand_out,
    output xor_out
);

reg a, b;

Gates gates(a, b, not_out, and_out, or_out, nand_out, xor_out);

initial begin
a = 0;
b = 0;
#100;
a = 1;
b = 0;
#100;
a = 0;
b = 1;
#100;
a = 1;
b = 1;
#100;
end

endmodule
