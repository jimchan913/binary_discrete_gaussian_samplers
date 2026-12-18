`timescale 1ns / 1ps

module pipelined_register(input wire clk,input wire reset, input wire en, input wire [9:0] d, output reg [9:0] q);

    always@(posedge clk, posedge reset)
        if(reset)
            q <= 10'b0;
        else if(en)
            q <= d;
endmodule
