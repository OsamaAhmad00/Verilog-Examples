`timescale 1ns / 1ps


module Counter(
    input[15:0] sw,
    input rst,
    input clk,
    input up, down, left, right,
    output[6:0] seg,
    output[3:0] an,
    output reg dp
);

wire switching_clk;
ClockDivider #(.STEP_WIDTH(16)) divider1(clk, sw, switching_clk);

wire slow_clk;
ClockDivider divider2(clk, 10, slow_clk);

reg[1:0] selector = 0;

always @ (posedge slow_clk) begin
    if (left == 1) selector <= selector + 1;
    else if (right == 1) selector <= selector - 1;
end

// TODO make it update by the very slow clock
wire[3:0] increment_by_button, decrement_by_button;
Decoder inc_decoder(up,   selector, increment_by_button);
Decoder dec_decoder(down, selector, decrement_by_button);

wire[2:0] increment_parent, decrement_parent;

wire[3:0] increment = increment_by_button | { increment_parent, 1'b0 };
wire[3:0] decrement = decrement_by_button | { decrement_parent, 1'b0 };

wire[6:0] digit1, digit2, digit3, digit4;

Digit d1(rst, slow_clk, increment[0], decrement[0], increment_parent[0], decrement_parent[0], digit1);
Digit d2(rst, slow_clk, increment[1], decrement[1], increment_parent[1], decrement_parent[1], digit2);
Digit d3(rst, slow_clk, increment[2], decrement[2], increment_parent[2], decrement_parent[2], digit3);
Digit d4(rst, slow_clk, increment[3], decrement[3], 0, 0, digit4);

reg[1:0] an_counter = 0;

assign seg = 
    (an_counter == 2'b00) ? digit1 :
    (an_counter == 2'b01) ? digit2 :
    (an_counter == 2'b10) ? digit3 :
    (an_counter == 2'b11) ? digit4 :
                            0;

always @ (posedge switching_clk) begin
    // dp is shifted
    dp <= ~((an_counter + 2'b01) == selector);  // Active-low
    an_counter <= an_counter + 1;
end

wire[3:0] an_inv;
Decoder an_decoder(1, an_counter, an_inv);
assign an = ~an_inv;  // Active-low

endmodule
