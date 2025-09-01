`timescale 1ns / 1ps

module ClockDiv(input[11:0] step, input clk100mhz, output reg clk1hz);

reg[26:0] counter = 0;

initial clk1hz = 1;

always @ (posedge clk100mhz) begin
    if (counter >= 49_999_999) begin
        counter <= 0;
        clk1hz <= ~clk1hz;
    end else counter <= counter + step;
end

endmodule

