`timescale 1ns / 1ps
module ber_eval_module(input wire clk, input wire rst, input wire en,
input wire [4:0] j_div_k_sq_integral_part, input wire [64:0] j_mod_k_sq_fractional_part,
 output wire ber_eval_done_tick, output wire ber_trial_accept);

     wire ber_integral_result;
     wire ber_frac_result;     
    reg[2:0] i_reg;
     wire [2:0] i_next;      
     wire  [1:0] rndbits_2;
     reg [1:0] rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5,
       rndbits_buffer_6, rndbits_buffer_7;
     reg [1:0] rndbits_buffer_1_next, rndbits_buffer_2_next, rndbits_buffer_3_next, rndbits_buffer_4_next, rndbits_buffer_5_next,
       rndbits_buffer_6_next, rndbits_buffer_7_next;  
       
       
    assign i_next = (i_reg == 7) ? 0 : i_reg + 1;       
    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            rndbits_buffer_1 <= 0;
            rndbits_buffer_2 <= 0;  
            rndbits_buffer_3 <= 0;     
            rndbits_buffer_4 <= 0;
            rndbits_buffer_5 <= 0;  
            rndbits_buffer_6 <= 0; 
            rndbits_buffer_7 <= 0;     
            i_reg <= 0;                                                         
        end
        else
        begin
            if(en)
            begin
                i_reg <= i_next;
                rndbits_buffer_1 <= rndbits_buffer_1_next;
                rndbits_buffer_2 <= rndbits_buffer_2_next;  
                rndbits_buffer_3 <= rndbits_buffer_3_next;     
                rndbits_buffer_4 <= rndbits_buffer_4_next;
                rndbits_buffer_5 <= rndbits_buffer_5_next;  
                rndbits_buffer_6 <= rndbits_buffer_6_next; 
                rndbits_buffer_7 <= rndbits_buffer_7_next;           
            end                                            
        end
    end
    always@*
    begin
        rndbits_buffer_1_next = rndbits_buffer_1;
        rndbits_buffer_2_next = rndbits_buffer_2;      
        rndbits_buffer_3_next = rndbits_buffer_3;
        rndbits_buffer_4_next = rndbits_buffer_4;     
        rndbits_buffer_5_next = rndbits_buffer_5;
        rndbits_buffer_6_next = rndbits_buffer_6;      
        rndbits_buffer_7_next = rndbits_buffer_7;            
        case(i_reg)                        
            3'b000: rndbits_buffer_1_next = rndbits_2;
            3'b0001: rndbits_buffer_2_next = rndbits_2;
            3'b010: rndbits_buffer_3_next = rndbits_2; 
            3'b011: rndbits_buffer_4_next = rndbits_2;
            3'b100: rndbits_buffer_5_next = rndbits_2;
            3'b101: rndbits_buffer_6_next = rndbits_2; 
            3'b110: rndbits_buffer_7_next = rndbits_2;                                                      
        endcase
    end       
    
    wire [15:0] rndbits_16;
     Trivium #(2) 
     Trivium_unrolled(clk, rst, en, 80'hf157e435e49e969bd7a3, 80'h34d1802eb617c703d874, rndbits_2);      

    assign rndbits_16 = {rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5, rndbits_buffer_6, rndbits_buffer_7, rndbits_2};
    ber_integral_eval eval_integral_part(rndbits_16, j_div_k_sq_integral_part, ber_integral_result);    
    ber_frac_eval eval_fractional_part(clk, rst, en, j_mod_k_sq_fractional_part, ber_eval_done_tick, ber_frac_result); 
    assign ber_trial_accept = ber_integral_result & ber_frac_result;
endmodule