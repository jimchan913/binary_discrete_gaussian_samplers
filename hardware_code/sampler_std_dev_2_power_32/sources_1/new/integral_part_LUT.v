`timescale 1ns / 1ps
module integral_part_truth_table(input wire [4:0] integral_multiple, output reg [4:0] integral_part);
    always@*
    begin
      case(integral_multiple)
      5'b0:
        integral_part = 0;
      5'b11001:
        integral_part = 1;
      5'b10010:
        integral_part = 2;
      5'b1011:
        integral_part = 3;
      5'b100:
        integral_part = 4;
      5'b11101:
        integral_part = 5;
      5'b10110:
        integral_part = 6;
      5'b1111:
        integral_part = 7;
      5'b1000:
        integral_part = 8;
      5'b1:
        integral_part = 9;
      5'b11010:
        integral_part = 10;
      5'b10011:
        integral_part = 11;
      5'b1100:
        integral_part = 12;
      5'b101:
        integral_part = 13;
      5'b11110:
        integral_part = 14;
      5'b10111:
        integral_part = 15;
      5'b10000:
        integral_part = 16;
      default: integral_part = 5'b0;
      endcase
    end
endmodule