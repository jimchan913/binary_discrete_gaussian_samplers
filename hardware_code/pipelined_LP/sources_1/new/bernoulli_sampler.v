`timescale 1ns / 1ps

module bernoulli_sampler(input wire clk, input wire rst,
  output wire [6:0] sample_z, output wire z_valid, output wire ber_eval_done_tick);
    
    wire [2:0] k; assign k = 3'b100;
    
    wire [3:0] sample_x; wire sample_x_valid;
    
    wire is_ber_eval_init, is_ber_eval_ready;
    assign is_ber_eval_ready = !is_ber_eval_init;
    control_fsm FSM(clk, rst, is_ber_eval_init);    
    
    wire z_sign;
    // uniform rng sampler
       
    wire bernoulli_trial_is_valid;
       
    wire [2:0] rnd_3bits;
    wire [2:0] sample_y_output;
    wire [2:0] sample_y_input;
    assign sample_y_input = {1'b0, rnd_3bits[1:0]};
    
    Bivium #(3)
    Bivium_instance_1(clk,rst, sample_x_valid,  80'h6b4472f5c89393f12319,
    80'hb21b3f8f65afd751475b, rnd_3bits); 
    
    assign z_sign = rnd_3bits[2];
    
    assign sample_y_output =  (z_sign == 1) ? sample_y_input : sample_y_input + 1;   
       
    binaryGaussian_sampler bingau_sampler(clk, rst, is_ber_eval_ready, {sample_x_valid, sample_x});     
    
    wire ber_eval_enable;
    assign ber_eval_enable = sample_x_valid | is_ber_eval_init; 
    
    wire bernoulli_trial_accept;    
        
    wire [5:0] kx_plus_y;

    
   wire [4:0] j_div_k_sq_integral_part; 
   wire [3:0] j_mod_k_sq_fractional_part;

    compute_module computation_module(sample_x, sample_y_output, k, kx_plus_y, j_div_k_sq_integral_part, j_mod_k_sq_fractional_part);    

    ber_eval_module evaluate_bernoulli_var(clk, rst, 
    ber_eval_enable, j_div_k_sq_integral_part, j_mod_k_sq_fractional_part, bernoulli_trial_accept);    

	 
    assign bernoulli_trial_is_valid = bernoulli_trial_accept && ber_eval_enable;
    assign z_valid = bernoulli_trial_is_valid; 
    assign sample_z = {z_sign, kx_plus_y};    
    assign ber_eval_done_tick = sample_x_valid;
endmodule
