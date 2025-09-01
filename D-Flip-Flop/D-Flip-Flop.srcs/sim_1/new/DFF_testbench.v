`timescale 1ns / 1ps

module DFF_testbench;

reg clk, rst, D;
wire Q, Qbar;

DFF dff(clk, rst, D, Q, Qbar);

always #50 clk = ~clk;

initial begin

clk = 1;
rst = 1;
D = 1;
#100

D = 0;
#100

rst = 0;
D = 1;
#100

D = 0;

forever #100 D = ~D;

end

endmodule
