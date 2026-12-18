`timescale 1ns / 1ps

module integral_table(input wire [6:0] j_integral_multiple_k_sq, output reg [4:0] integral_part);
    wire [4:0] addr;
    assign addr = j_integral_multiple_k_sq[6:2];
    always@*
    begin
      case(addr)
      5'b0:
        integral_part = 0;
      5'b10001:
        integral_part = 1;
      5'b10:
        integral_part = 2;
      5'b10011:
        integral_part = 3;
      5'b100:
        integral_part = 4;
      5'b10101:
        integral_part = 5;
      5'b110:
        integral_part = 6;
      5'b10111:
        integral_part = 7;
      5'b1000:
        integral_part = 8;
      5'b11001:
        integral_part = 9;
      5'b1010:
        integral_part = 10;
      5'b11011:
        integral_part = 11;
      5'b1100:
        integral_part = 12;
      5'b11101:
        integral_part = 13;
      5'b1110:
        integral_part = 14;
      5'b11111:
        integral_part = 15;
      5'b10000:
        integral_part = 16;
      default: integral_part = 5'b0;
      endcase
    end
endmodule