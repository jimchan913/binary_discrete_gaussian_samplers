`timescale 1ns / 1ps

module ber_vec_table_14(input wire [1:0] addr, output reg [15:0] ber_vec);
    always@*
    begin
      case(addr)
        2'b00:
        begin
            ber_vec = 16'b1110100010010111;
        end
        2'b01:
        begin
            ber_vec = 16'b0110010110110001;
        end
        2'b10:
        begin
            ber_vec = 16'b0100100001011101;
        end
        2'b11:
        begin
            ber_vec = 16'b0101000010111000;
        end
      endcase
    end
endmodule