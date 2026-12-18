`timescale 1ns / 1ps

module ber_vec_table_7(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b0110101111111111;
        end
        2'b01:
        begin
            ber_vec = 16'b1000101110111101;
        end
        2'b10:
        begin
            ber_vec = 16'b1100110010010011;
        end
        2'b11:
        begin
            ber_vec = 16'b0100000100010100;
        end
      endcase
    end
endmodule