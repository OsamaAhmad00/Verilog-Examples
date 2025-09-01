`timescale 1ns / 1ps


module Digit(
    input rst,
    input clk,
    input increment,
    input decrement,
    output reg increment_parent = 0,
    output reg decrement_parent = 0,
    output reg[6:0] digit_out
);

reg[3:0] digit = 0;

always @ (posedge clk) begin
    if (rst == 1) digit = 0;
    else begin
        if (increment == 1)
            digit = digit + 1;
        else if (decrement == 1)
            digit = digit - 1;    
        
        if (digit == 10) begin
            digit = 0;
            increment_parent = 1;
            decrement_parent = 0;
        end else if (digit == 4'b1111) begin 
            // Overflow (-1)
            digit = 9;
            increment_parent = 0;
            decrement_parent = 1;
        end else begin
            increment_parent = 0;
            decrement_parent = 0;
        end
    end
end

always @(*) case (digit)
    4'h0: digit_out = 7'b1000000; // 0: a,b,c,d,e,f on
    4'h1: digit_out = 7'b1111001; // 1: b,c on
    4'h2: digit_out = 7'b0100100; // 2: a,b,d,e,g on
    4'h3: digit_out = 7'b0110000; // 3: a,b,c,d,g on
    4'h4: digit_out = 7'b0011001; // 4: b,c,f,g on
    4'h5: digit_out = 7'b0010010; // 5: a,c,d,f,g on
    4'h6: digit_out = 7'b0000010; // 6: a,c,d,e,f,g on
    4'h7: digit_out = 7'b1111000; // 7: a,b,c on
    4'h8: digit_out = 7'b0000000; // 8: all segments on
    4'h9: digit_out = 7'b0010000; // 9: a,b,c,d,f,g on
    4'hA: digit_out = 7'b0001000; // A: a,b,c,e,f,g on
    4'hB: digit_out = 7'b0000011; // b: c,d,e,f,g on
    4'hC: digit_out = 7'b1000110; // C: a,d,e,f on
    4'hD: digit_out = 7'b0100001; // d: b,c,d,e,g on
    4'hE: digit_out = 7'b0000110; // E: a,d,e,f,g on
    4'hF: digit_out = 7'b0001110; // F: a,e,f,g on
    default: digit_out = 7'b1111111; // Invalid input: all segments off
endcase 
    
endmodule
