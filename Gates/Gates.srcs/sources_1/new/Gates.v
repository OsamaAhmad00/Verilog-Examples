`timescale 1ns / 1ps

module Gates(
    input a, 
    input b, 
    
    output not_out,
    output and_out, 
    output or_out, 
    output nand_out,
    output xor_out
);

NotGate not_gate(a, not_out);
AndGate and_gate(a, b, and_out);
OrGate or_gate(a, b, or_out);
NandGate nand_gate(a, b, nand_out);
XOrGate xor_gate(a, b, xor_out);

endmodule
