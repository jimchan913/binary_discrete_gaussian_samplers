`timescale 1ns / 1ps

module ber_vec_table_2(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0111111111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1000100110100101;
        end
        2'b10:
        begin
            ber_vec = 16'b0001111111101001;
        end
        2'b11:
        begin
            ber_vec = 16'b0100110011111101;
        end
      endcase
    end
endmodule