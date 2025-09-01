`timescale 1ns / 1ps


module JK_FF_testbench;

reg clk, rst, J, K;
wire Q, Qbar;

JK_FF jkff(clk, rst, J, K, Q, Qbar);

always #1 clk = ~clk;

initial begin

clk = 1;
rst = 0;
#1000000000

J = 1;
K = 0;
#1000000000

J = 0;
K = 1;
#1000000000

J = 1;
K = 1;

end

endmodule
