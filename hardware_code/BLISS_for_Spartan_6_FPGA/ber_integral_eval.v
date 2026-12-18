`timescale 1ns / 1ps

module ber_integral_eval(input wire [15:0] rndbits, input wire [4:0] integral_part, output wire ber_integral_result);

    wire [4:0] ber_eval_vector;
    
    assign ber_eval_vector = {(rndbits[15:0] == 16'b1000000000000000), (rndbits[14:7] == 8'b10000000), (rndbits[6:3] == 4'b1000), rndbits[2:1] == 2'b10, rndbits[0] == 1'b1};
    assign ber_integral_result = (ber_eval_vector & integral_part) == integral_part;
endmodule
