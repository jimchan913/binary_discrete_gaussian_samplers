`timescale 1ns / 1ps


module tb_subtract(

    );
    wire [32:0] a = 888395582; 
    wire [28:0] ksq = 444197776;
    wire [28:0] b;
    wire [28:0] c;
    assign b = a % ksq;
    assign c = a - b;
endmodule
