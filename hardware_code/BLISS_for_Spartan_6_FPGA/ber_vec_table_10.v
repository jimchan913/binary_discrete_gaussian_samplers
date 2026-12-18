`timescale 1ns / 1ps

module ber_vec_table_10(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0011100101111111;
        end
        2'b01:
        begin
            ber_vec = 16'b0001100111000111;
        end
        2'b10:
        begin
            ber_vec = 16'b0100000010001111;
        end
        2'b11:
        begin
            ber_vec = 16'b0110100011111111;
        end
      endcase
    end
endmodule