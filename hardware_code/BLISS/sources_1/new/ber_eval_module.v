`timescale 1ns / 1ps
module ber_eval_module(input wire clk, input wire rst, input wire en,input wire [4:0] j_div_k_sq_integral_part, input wire [15:0] j_mod_k_sq_fractional_part, output wire ber_eval_done_tick, output wire ber_trial_accept);

     wire ber_integral_result;
     wire ber_frac_result;
     wire [15:0] rndbits;
     Trivium #(16)
     Trivium_unrolled(clk, rst, ber_eval_done_tick, 80'hf157e435e49e969bd7a3, 80'h34d1802eb617c703d874, rndbits);      
    
    ber_integral_eval eval_integral_part(rndbits, j_div_k_sq_integral_part, ber_integral_result);    
    ber_frac_eval eval_fractional_part(clk, rst, en, j_mod_k_sq_fractional_part, ber_eval_done_tick, ber_frac_result); 
    assign ber_trial_accept = ber_integral_result & ber_frac_result;
endmodule