`timescale 1ns / 1ps
module ber_eval_module(input wire clk, input wire rst, input wire en, 
input wire [4:0] j_div_k_sq_integral_part, input wire [6:0] j_mod_k_sq_fractional_part,
 output wire ber_trial_accept);
    wire [13:0] pipelined_reg_1_input;
    wire [13:0] pipelined_reg_1_output;
    wire [13:0] pipelined_reg_2_input;
    wire [13:0] pipelined_reg_2_output;
    wire [13:0] pipelined_reg_3_input;
    wire [13:0] pipelined_reg_3_output;
    wire [13:0] pipelined_reg_4_input;
    wire [13:0] pipelined_reg_4_output;
    wire [13:0] pipelined_reg_5_input;
    wire [13:0] pipelined_reg_5_output;
    wire [6:0] bernoulli_boolvector_result;  
    wire ber_frac_result;
    wire ber_integral_result;
        // stage 1    
    ber_eval_stage_1 pipeline_stage_1(clk, rst, en, pipelined_reg_1_input);
    intermediate_reg pipeline_register_1(clk, rst, en, pipelined_reg_1_input, pipelined_reg_1_output); 
        // stage 2
    ber_eval_stage_2  pipeline_stage_2(clk, rst, en, pipelined_reg_1_output, pipelined_reg_2_input);
   intermediate_reg pipeline_register_2(clk, rst, en, pipelined_reg_2_input, pipelined_reg_2_output);   
       // stage 3
    ber_eval_stage_3  pipeline_stage_3(clk, rst, en, pipelined_reg_2_output, pipelined_reg_3_input);   
    intermediate_reg pipeline_register_3(clk, rst, en, pipelined_reg_3_input, pipelined_reg_3_output);     
       // stage 4
    ber_eval_stage_4  pipeline_stage_4(clk, rst, en, pipelined_reg_3_output, bernoulli_boolvector_result);        
    
    wire [15:0] rndbits_16;
     Trivium #(16)
     Trivium_unrolled_16(clk, rst, en, 80'hb45ffc80499daac770e8, 80'h86bfff323358fdf2bc1b, rndbits_16);   
                   
    assign ber_frac_result = (bernoulli_boolvector_result & j_mod_k_sq_fractional_part) == j_mod_k_sq_fractional_part; 
    ber_integral_eval eval_integral_part(rndbits_16, j_div_k_sq_integral_part, ber_integral_result);    
  
    assign ber_trial_accept = ber_integral_result & ber_frac_result;
endmodule
