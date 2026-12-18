`timescale 1ns / 1ps

module ber_vec_table_9(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0101001011111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1110010111001111;
        end
        2'b10:
        begin
            ber_vec = 16'b0010110000101010;
        end
        2'b11:
        begin
            ber_vec = 16'b0001001111001100;
        end
      endcase
    end
endmodule