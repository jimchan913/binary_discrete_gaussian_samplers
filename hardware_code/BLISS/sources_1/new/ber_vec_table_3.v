`timescale 1ns / 1ps

module ber_vec_table_3(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b1011111111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1011110111010010;
        end
        2'b10:
        begin
            ber_vec = 16'b1111100110010101;
        end
        2'b11:
        begin
            ber_vec = 16'b0011111111011001;
        end
      endcase
    end
endmodule