`timescale 1ns / 1ps

module compute_module(input wire [3:0] x, input wire [32:0] y, input wire [32:0] k,
                       output wire [35:0] kx_plus_y,  output wire [4:0] j_integral_multiple, output wire [64:0] j_fractional_part);
    wire [64:0] k_sq;
    assign k_sq = 65'b10110001011100100001011111111000001100000100011100111111010011001;

    wire [68:0] j;
    wire [35:0] t;
    assign t = k*x;
    assign kx_plus_y = t+y;
    assign j = y*(y + 2*t);
    assign j_fractional_part = j % k_sq;   
    assign j_integral_multiple = j - j_fractional_part;
endmodule
