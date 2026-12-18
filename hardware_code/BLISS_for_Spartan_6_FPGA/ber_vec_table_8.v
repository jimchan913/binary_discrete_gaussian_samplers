`timescale 1ns / 1ps

module ber_vec_table_8(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0000010111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b0101101110011110;
        end
        2'b10:
        begin
            ber_vec = 16'b1100010001011101;
        end
        2'b11:
        begin
            ber_vec = 16'b1110111110001010;
        end
      endcase
    end
endmodule