`timescale 1ns / 1ps

module ber_vec_table_6(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b1101011111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1100111101111010;
        end
        2'b10:
        begin
            ber_vec = 16'b1100001110110111;
        end
        2'b11:
        begin
            ber_vec = 16'b1001010100110100;
        end
      endcase
    end
endmodule