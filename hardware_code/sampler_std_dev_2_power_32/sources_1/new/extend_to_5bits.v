`timescale 1ns / 1ps

module extend_to_5bits(input wire bit, output wire [4:0] five_bits);
    assign five_bits = bit ? 5'b11111 : 5'b00000;
endmodule
