`timescale 1ns / 1ps

module ber_vec_table_5(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0010111111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1100111111110100;
        end
        2'b10:
        begin
            ber_vec = 16'b0010011000111101;
        end
        2'b11:
        begin
            ber_vec = 16'b1010010010110111;
        end
      endcase
    end
endmodule