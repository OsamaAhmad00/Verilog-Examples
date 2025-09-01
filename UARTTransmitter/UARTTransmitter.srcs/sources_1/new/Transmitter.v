`timescale 1ns / 1ps


module Transmitter(
    input rst,
    input clk,
    input[7:0] in_data,
    input transmit_signal,
    output reg tx
);

localparam IDLE_BIT = 1'b1, START_BIT = 1'b0, STOP_BIT = 1'b1;
localparam IDLE = 1'b0, TRANSMITTING = 1'b1;
localparam BUFF_WIDTH = 1 + 8 + 1;

reg[1:0] state = IDLE;
reg[BUFF_WIDTH - 1:0] buffer;
reg[3:0] bit_counter = 0;

always @ (posedge clk or posedge rst) begin
    if (rst == 1) begin
        state <= IDLE;
        tx <= IDLE_BIT;
        buffer <= 0;
        bit_counter = 0;
    end else case (state)
        IDLE: begin
            tx <= IDLE_BIT;
            if (transmit_signal == 1) begin
                state <= TRANSMITTING;
                buffer <= { STOP_BIT, in_data , START_BIT };
            end
        end        
                      
        TRANSMITTING: begin
            tx <= buffer[0];
            buffer <= buffer >> 1;
            bit_counter <= bit_counter + 1;
            if (bit_counter == (BUFF_WIDTH - 1)) begin
                state <= IDLE;
                bit_counter <= 0;
            end
        end
    endcase
end

endmodule
