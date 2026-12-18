`timescale 1ns / 1ps
module ber_eval_module(input wire clk, input wire rst, input wire en,input wire [4:0] j_div_k_sq_integral_part, 
  input wire [92:0] j_mod_k_sq_fractional_part, output wire ber_eval_done_tick, output wire ber_trial_accept);
     wire ber_integral_result;
     wire ber_frac_result;
     
     reg[3:0] i_reg;
     wire [3:0] i_next;      
     wire  rndbit;
     reg rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5,
       rndbits_buffer_6, rndbits_buffer_7, rndbits_buffer_8, rndbits_buffer_9, rndbits_buffer_10, rndbits_buffer_11,
       rndbits_buffer_12, rndbits_buffer_13, rndbits_buffer_14, rndbits_buffer_15;   
     reg rndbits_buffer_1_next, rndbits_buffer_2_next, rndbits_buffer_3_next, rndbits_buffer_4_next, rndbits_buffer_5_next,
       rndbits_buffer_6_next, rndbits_buffer_7_next, rndbits_buffer_8_next, rndbits_buffer_9_next, rndbits_buffer_10_next, rndbits_buffer_11_next,
       rndbits_buffer_12_next, rndbits_buffer_13_next, rndbits_buffer_14_next, rndbits_buffer_15_next;   
       
       
    assign i_next = (i_reg == 15) ? 0 : i_reg + 1;       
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
            rndbits_buffer_8 <= 0;
            rndbits_buffer_9 <= 0;  
            rndbits_buffer_10 <= 0; 
            rndbits_buffer_11 <= 0; 
            rndbits_buffer_12 <= 0;     
            rndbits_buffer_13 <= 0;
            rndbits_buffer_14 <= 0;  
            rndbits_buffer_15 <= 0; 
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
                rndbits_buffer_8 <= rndbits_buffer_8_next;
                rndbits_buffer_9 <= rndbits_buffer_9_next;  
                rndbits_buffer_10 <= rndbits_buffer_10_next;        
                rndbits_buffer_11 <= rndbits_buffer_11_next;     
                rndbits_buffer_12 <= rndbits_buffer_12_next;
                rndbits_buffer_13 <= rndbits_buffer_13_next;  
                rndbits_buffer_14 <= rndbits_buffer_14_next;    
                rndbits_buffer_15 <= rndbits_buffer_15_next;         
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
        rndbits_buffer_8_next = rndbits_buffer_8;  
        rndbits_buffer_9_next = rndbits_buffer_9;
        rndbits_buffer_10_next = rndbits_buffer_10;  
        rndbits_buffer_11_next = rndbits_buffer_11;      
        rndbits_buffer_12_next = rndbits_buffer_12;      
        rndbits_buffer_13_next = rndbits_buffer_13;      
        rndbits_buffer_14_next = rndbits_buffer_14;   
        rndbits_buffer_15_next = rndbits_buffer_15;  
                                                                
        case(i_reg)                        
            4'b0000: rndbits_buffer_1_next = rndbit;
            4'b0001: rndbits_buffer_2_next = rndbit;
            4'b0010: rndbits_buffer_3_next = rndbit; 
            4'b0011: rndbits_buffer_4_next = rndbit;
            4'b0100: rndbits_buffer_5_next = rndbit;
            4'b0101: rndbits_buffer_6_next = rndbit; 
            4'b0110: rndbits_buffer_7_next = rndbit; 
            4'b0111: rndbits_buffer_8_next = rndbit; 
            4'b1000: rndbits_buffer_9_next = rndbit;  
            4'b1001: rndbits_buffer_10_next = rndbit;    
            4'b1010: rndbits_buffer_11_next = rndbit;   
            4'b1011: rndbits_buffer_12_next = rndbit; 
            4'b1100: rndbits_buffer_13_next = rndbit; 
            4'b1101: rndbits_buffer_14_next = rndbit; 
            4'b1110: rndbits_buffer_15_next = rndbit;                                                       
        endcase
    end       
    
     wire [15:0] rndbits_16;
     Trivium #(1) 
     trivium_unrolled(clk, rst, en, 80'hf157e435e49e969bd7a3, 80'h34d1802eb617c703d874, rndbit);      

    assign rndbits_16 = { rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5, rndbits_buffer_6, rndbits_buffer_7, rndbits_buffer_8,
                          rndbits_buffer_9, rndbits_buffer_10, rndbits_buffer_11, rndbits_buffer_12, rndbits_buffer_13, rndbits_buffer_14, rndbits_buffer_15, rndbit};


    ber_integral_eval eval_integral_part(rndbits_16, j_div_k_sq_integral_part, ber_integral_result);    
    ber_frac_eval eval_fractional_part(.clk(clk), .rst(rst), .en(en), .j_frac_part(j_mod_k_sq_fractional_part), .ber_eval_done_tick(ber_eval_done_tick), .ber_frac_accept(ber_frac_result)); 
    assign ber_trial_accept = ber_integral_result & ber_frac_result;
endmodule