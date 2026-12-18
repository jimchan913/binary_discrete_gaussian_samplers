`timescale 1ns / 1ps

module intermediate_reg(input clk, reset, en, input [7:0] d, output reg [7:0] q);

    always@(posedge clk, posedge reset)
        if(reset)
            q <= 8'b0;
        else if(en)
            q <= d;
endmodule
