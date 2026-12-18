`timescale 1ns / 1ps

module ber_vec_table_11(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0111110010111111;
        end
        2'b01:
        begin
            ber_vec = 16'b0110001011100011;
        end
        2'b10:
        begin
            ber_vec = 16'b0011010011110101;
        end
        2'b11:
        begin
            ber_vec = 16'b0101100010111111;
        end
      endcase
    end
endmodule