`timescale 1ns / 1ps

module compute_module(input wire [3:0] x, input wire [46:0] y, input wire [46:0] k,
                       output wire [49:0] kx_plus_y, /*output wire [4:0] j_integral_part*/output wire [6:0] j_integral_multiple_k_sq, output wire [92:0] j_fractional_part);
    wire [92:0] k_sq;
    assign k_sq = 93'b101011110000000010110010111111001101011011110010010011101101110000010011111010000110001000100;
                     

    wire [97:0] j;
    wire [49:0] t;
    
   //wire [97:0] j_integral_multiple_k_sq;        
    assign t = k*x;
    assign kx_plus_y = t+y;
    assign j = y*(y + 2*t);
    assign j_fractional_part = j % k_sq;   
    assign j_integral_multiple_k_sq = (j - j_fractional_part);
    //assign j_integral_part = (j_integral_multiple_k_sq[6] && (j_integral_multiple_k_sq[5:2] == 4'b0)) ? 5'b10000 : {1'b0, j_integral_multiple_k_sq[5:2]};
endmodule
