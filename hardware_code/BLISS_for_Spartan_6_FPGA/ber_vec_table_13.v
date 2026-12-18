`timescale 1ns / 1ps

module ber_vec_table_13(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0111101100101111;
        end
        2'b01:
        begin
            ber_vec = 16'b0110110011110001;
        end
        2'b10:
        begin
            ber_vec = 16'b0010001110110110;
        end
        2'b11:
        begin
            ber_vec = 16'b0110001011000001;
        end
      endcase
    end
endmodule