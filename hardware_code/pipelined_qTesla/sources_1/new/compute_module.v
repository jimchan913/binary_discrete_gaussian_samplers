`timescale 1ns / 1ps

module compute_module(input wire [3:0] x, input wire [3:0] y, input wire [3:0] k,
                       output wire [6:0] kx_plus_y, output wire [4:0] addr_for_integral_part, output wire [6:0] j_fractional_part);
    wire [6:0] k_sq;
    assign k_sq = 100;
    
    wire [11:0] j;
    wire [11:0] t;
    wire [11:0] j_integral_multiple_k_sq;

    assign t = k*x;
    assign kx_plus_y = t+y;
    assign j = y*(y + 2*t);
    assign j_fractional_part = j % k_sq;
    assign j_integral_multiple_k_sq = j - j_fractional_part;
    assign addr_for_integral_part = j_integral_multiple_k_sq[6:2];

endmodule
