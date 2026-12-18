`timescale 1ns / 1ps

module ber_vec_table_12(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0001011001011111;
        end
        2'b01:
        begin
            ber_vec = 16'b0000111001100000;
        end
        2'b10:
        begin
            ber_vec = 16'b0101010100000011;
        end
        2'b11:
        begin
            ber_vec = 16'b1101011100010101;
        end
      endcase
    end
endmodule