`timescale 1ns / 1ps

module bernoulli_sampler(input wire clk, input wire rst,
  output wire [36:0] sample_z, output wire z_valid, output wire ber_eval_done_tick, output wire b, output wire [15:0] r);
    
    wire [32:0] k;
    assign k = 33'b100101101011010101011111001000101;
    
    wire write_binary_gaussian_fifo_enable;
    wire [1:0] binary_gaussian_fifo_counter; 
     wire binary_gaussian_fifo_full; wire binary_gaussian_fifo_empty;
    wire [3:0] sample_x_input; wire sample_x_valid;
    wire [3:0] sample_x_output;
    wire binary_gaussian_sampler_en;

    wire bernoulli_evaluation_enable;       
    wire z_sign;
    // uniform rng sampler
       
    wire bernoulli_trial_is_valid;
       

    wire [32:0] fifo_y_input; wire [32:0] fifo_y_output;
    wire [32:0] sample_y_output; 

    wire uniform_sampler_en;   
 
    Trivium #(33)
    Trivium_unrolled_33(clk,rst, uniform_sampler_en,  80'hd063bf3ed71a32312f91,
    80'h24b36abdabc0c333aef1, fifo_y_input);
    
    Trivium #(1)
    Trivium_instance_1(clk,rst, ber_eval_done_tick,  80'h6b4472f5c89393f12319,
    80'hb21b3f8f65afd751475b, z_sign);
    
    wire write_uniform_sampler_fifo_enable;
    wire uniform_sampler_fifo_empty;
    wire uniform_sampler_fifo_full;
    wire [2:0] uniform_sampler_fifo_counter;
    
    assign write_uniform_sampler_fifo_enable = (fifo_y_input < k) && uniform_sampler_en;
    subsampler_FSM finite_state_machine_for_uniform_sampling(clk, rst, uniform_sampler_fifo_full, uniform_sampler_en);

    fifo_33bit FIFO_QUEUE_1(clk, rst, fifo_y_input, fifo_y_output, write_uniform_sampler_fifo_enable, ber_eval_done_tick,
      uniform_sampler_fifo_empty, uniform_sampler_fifo_full, uniform_sampler_fifo_counter);    
    
    assign sample_y_output =  (z_sign == 1) ?  fifo_y_output : fifo_y_output + 1;   // TODO: needs to change, add FIFO and accept if value is less than K   
       
    binaryGaussian_sampler bingau_sampler(clk, rst, binary_gaussian_sampler_en, {sample_x_valid, sample_x_input});    
    assign write_binary_gaussian_fifo_enable = sample_x_valid & binary_gaussian_sampler_en;
    fifo_4bit FIFO_QUEUE_2(clk, rst, sample_x_input, sample_x_output, write_binary_gaussian_fifo_enable, ber_eval_done_tick, binary_gaussian_fifo_empty, binary_gaussian_fifo_full, binary_gaussian_fifo_counter);
    subsampler_FSM finite_state_machine_for_binary_gaussian_sampling(clk, rst, binary_gaussian_fifo_full, binary_gaussian_sampler_en);     
    
    wire bernoulli_trial_accept;    
        
    wire [35:0] kx_plus_y;

   wire [4:0] j_integral_multiple;
   wire [4:0] j_div_k_sq_integral_part;
    
   wire [64:0] j_mod_k_sq_fractional_part;

    compute_module computation_module(.x(sample_x_output), .y(sample_y_output), .k(k), .kx_plus_y(kx_plus_y), 
    .j_integral_multiple(j_integral_multiple), .j_fractional_part(j_mod_k_sq_fractional_part));    
    integral_part_truth_table integral_part_LUT(j_integral_multiple, j_div_k_sq_integral_part);

    wire one_fifo_is_empty;
    ber_eval_module evaluate_bernoulli_var(.clk(clk), .rst(rst),  .en(bernoulli_evaluation_enable && !one_fifo_is_empty),
      .j_div_k_sq_integral_part(j_div_k_sq_integral_part), .j_mod_k_sq_fractional_part(j_mod_k_sq_fractional_part),
      .ber_eval_done_tick(ber_eval_done_tick), .ber_trial_accept(bernoulli_trial_accept)); 
      
    assign one_fifo_is_empty = (binary_gaussian_fifo_empty || uniform_sampler_fifo_empty);
        
    ber_eval_enable_FSM bernoulli_evaluation_enable_finite_state_machine(.clk(clk), .rst(rst),
     .one_fifo_is_empty(one_fifo_is_empty),
     .binary_gaussian_fifo_full(binary_gaussian_fifo_full), .uniform_fifo_full(uniform_sampler_fifo_full), 
     .ber_eval_en(bernoulli_evaluation_enable));
    
    assign bernoulli_trial_is_valid = bernoulli_trial_accept && ber_eval_done_tick;
    assign z_valid = bernoulli_trial_is_valid; 
    assign sample_z = {z_sign, kx_plus_y};    
endmodule