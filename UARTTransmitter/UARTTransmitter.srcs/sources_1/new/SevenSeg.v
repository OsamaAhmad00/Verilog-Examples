`timescale 1ns / 1ps


module SevenSeg(
    input[3:0] in,
    output[6:0] out
);

assign out = 
    (in == 4'h0) ? 7'b1000000 : // 0: a,b,c,d,e,f on (reversed from 7'b0000001)
    (in == 4'h1) ? 7'b1111001 : // 1: b,c on (reversed from 7'b1001111)
    (in == 4'h2) ? 7'b0100100 : // 2: a,b,d,e,g on (reversed from 7'b0010010)
    (in == 4'h3) ? 7'b0110000 : // 3: a,b,c,d,g on (reversed from 7'b0000110)
    (in == 4'h4) ? 7'b0011001 : // 4: b,c,f,g on (reversed from 7'b1001100)
    (in == 4'h5) ? 7'b0010010 : // 5: a,c,d,f,g on (reversed from 7'b0100100)
    (in == 4'h6) ? 7'b0000010 : // 6: a,c,d,e,f,g on (reversed from 7'b0100000)
    (in == 4'h7) ? 7'b1111000 : // 7: a,b,c on (reversed from 7'b0001111)
    (in == 4'h8) ? 7'b0000000 : // 8: all segments on (reversed from 7'b0000000)
    (in == 4'h9) ? 7'b0010000 : // 9: a,b,c,d,f,g on (reversed from 7'b0000100)
    (in == 4'hA) ? 7'b0001000 : // A: a,b,c,e,f,g on (reversed from 7'b0001000)
    (in == 4'hB) ? 7'b0000011 : // b: c,d,e,f,g on (reversed from 7'b1100000)
    (in == 4'hC) ? 7'b1000110 : // C: a,d,e,f on (reversed from 7'b0110001)
    (in == 4'hD) ? 7'b0100001 : // d: b,c,d,e,g on (reversed from 7'b1000010)
    (in == 4'hE) ? 7'b0000110 : // E: a,d,e,f,g on (reversed from 7'b0110000)
    (in == 4'hF) ? 7'b0001110 : // F: a,e,f,g on (reversed from 7'b0111000)
                   7'b1000001; // Invalid
    
endmodule
