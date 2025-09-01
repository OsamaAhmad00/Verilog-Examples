`timescale 1ns / 1ps


module JK_FF(
    input wire clk, rst, J, K, 
    input wire up, down,
    output reg Q = 0, Qbar = 1
);

reg[11:0] step = 1;
wire clk_slow;
ClockDiv divider(step, clk, clk_slow);

always @ (posedge clk_slow) begin
    if (rst == 1) step = 1;
    else if (up == 1) step = step + 1;
    else if (down == 1) step = step - 1;
    if (step == 0) step = 1;
end

always @ (posedge clk_slow) begin
    if (rst == 1) begin
        Q = 0;
        Qbar = 1;
    end else case ({ J, K })
     // 2'b00: begin Q = Q; Qbar = Qbar; end
        2'b01: begin Q = 0; Qbar = 1; end
        2'b10: begin Q = 1; Qbar = 0; end
        2'b11: begin Q = ~Q; Qbar = ~Qbar; end
    endcase
end

endmodule
