`timescale 1ns / 1ps

module bernoulli_sampler(input wire clk, input wire rst,
  output wire [50:0] sample_z, output wire z_valid, output wire ber_eval_done_tick);
    
    wire [46:0] k;
    assign k = 47'b10010101101010101101111011100000110001100101110;
           
    wire write_binary_gaussian_fifo_enable;
    wire [1:0] binary_gaussian_fifo_counter; 
    wire binary_gaussian_fifo_full; wire binary_gaussian_fifo_empty;
    wire [3:0] sample_x_input;
    wire sample_x_valid;
    wire [3:0] sample_x_output;
    wire binary_gaussian_sampler_en;

    wire bernoulli_evaluation_enable;       
    wire z_sign;
    // uniform rng sampler

    wire bernoulli_trial_is_valid;
       
    
    wire [46:0] fifo_y_input; wire [46:0] fifo_y_output;
    wire [46:0] sample_y_output; 

    wire uniform_sampler_en;   
         
    //wire ber_eval_done_tick;         
    Trivium #(47)
    trivium_unrolled_47(clk,rst, uniform_sampler_en,  80'hd063bf3ed71a32312f91,
    80'h24b36abdabc0c333aef1, fifo_y_input);
    
    Trivium #(1)
    trivium_instance_1(clk,rst, ber_eval_done_tick,  80'h6b4472f5c89393f12319,
    80'hb21b3f8f65afd751475b, z_sign);
    
    wire write_uniform_sampler_fifo_enable; wire uniform_sampler_fifo_empty; wire uniform_sampler_fifo_full;
    wire [2:0]  uniform_sampler_fifo_counter;
    assign write_uniform_sampler_fifo_enable = (fifo_y_input < k) & uniform_sampler_en;
    subsampler_FSM finite_state_machine_for_uniform_sampling(clk, rst, uniform_sampler_fifo_full, uniform_sampler_en);

    fifo_47bit FIFO_QUEUE_1(clk, rst, fifo_y_input, fifo_y_output, write_uniform_sampler_fifo_enable, ber_eval_done_tick,
      uniform_sampler_fifo_empty, uniform_sampler_fifo_full, uniform_sampler_fifo_counter);    
    
    assign sample_y_output =  (z_sign == 1) ?  fifo_y_output : fifo_y_output + 1;   // TODO: needs to change, add FIFO and accept if value is less than K   
       
    binaryGaussian_sampler bingau_sampler(clk, rst, binary_gaussian_sampler_en, {sample_x_valid,sample_x_input});    
    assign write_binary_gaussian_fifo_enable = sample_x_valid & binary_gaussian_sampler_en;
    fifo_4bit FIFO_QUEUE_2(clk, rst, sample_x_input, sample_x_output, write_binary_gaussian_fifo_enable, ber_eval_done_tick, binary_gaussian_fifo_empty, binary_gaussian_fifo_full, binary_gaussian_fifo_counter);
    subsampler_FSM finite_state_machine_for_binary_gaussian_sampling(clk, rst, binary_gaussian_fifo_full, binary_gaussian_sampler_en);     
    
    wire bernoulli_trial_accept;    
        
    wire [49:0] kx_plus_y;

   wire [6:0] j_integral_multiple_k_sq;
   wire [4:0] j_div_k_sq_integral_part;
   wire [92:0] j_mod_k_sq_fractional_part;

    compute_module computation_module(sample_x_output, sample_y_output, k, kx_plus_y, j_integral_multiple_k_sq, j_mod_k_sq_fractional_part);  
    integral_table integral_part_truth_table(j_integral_multiple_k_sq, j_div_k_sq_integral_part);  
    wire one_fifo_is_empty;
    assign one_fifo_is_empty = (binary_gaussian_fifo_empty || uniform_sampler_fifo_empty);
    /*module ber_eval_module(input wire clk, input wire rst, input wire en,input wire [4:0] j_div_k_sq_integral_part, 
  input wire [92:0] j_mod_k_sq_fractional_part, output wire ber_eval_done_tick,
   output wire ber_trial_accept, output wire ber_frac_accept, output wire rndbits_16);*/
    ber_eval_module evaluate_bernoulli_var(.clk(clk), .rst(rst), .en(bernoulli_evaluation_enable && !one_fifo_is_empty),
      .j_div_k_sq_integral_part(j_div_k_sq_integral_part), .j_mod_k_sq_fractional_part(j_mod_k_sq_fractional_part),
       .ber_eval_done_tick(ber_eval_done_tick), .ber_trial_accept(bernoulli_trial_accept)); // change to ber_accept
    ber_eval_enable_FSM bernoulli_evaluation_enable_finite_state_machine(.clk(clk), .rst(rst),
     .one_fifo_is_empty(one_fifo_is_empty),
     .binary_gaussian_fifo_full(binary_gaussian_fifo_full), .uniform_fifo_full(uniform_sampler_fifo_full), 
     .ber_eval_en(bernoulli_evaluation_enable));
    
    assign bernoulli_trial_is_valid = bernoulli_trial_accept & ber_eval_done_tick;
    assign z_valid = bernoulli_trial_is_valid; 
    assign sample_z = {z_sign, kx_plus_y};    
endmodule