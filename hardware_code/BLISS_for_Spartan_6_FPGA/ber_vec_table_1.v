`timescale 1ns / 1ps

module ber_vec_table_1(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b1111111111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1111010101001011;
        end
        2'b10:
        begin
            ber_vec = 16'b0010111100011001;
        end
        2'b11:
        begin
            ber_vec = 16'b0110110010001110;
        end
      endcase
    end
endmodule