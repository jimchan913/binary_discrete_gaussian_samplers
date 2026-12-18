`timescale 1ns / 1ps

module compute_module(input wire [3:0] x, input wire [2:0] y, input wire [2:0] k,
                       output wire [5:0] kx_plus_y, output wire [4:0] j_integral_part, output wire [3:0]j_fractional_part);
                       
    wire [8:0] j;
    wire [5:0] t;
    assign t = k*x;
    assign kx_plus_y = t+y;
    assign j = y*(y + 2*t);
    assign j_integral_part = j[8:4];
    assign j_fractional_part = j[3:0];
endmodule
