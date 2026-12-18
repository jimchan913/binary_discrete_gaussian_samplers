`timescale 1ns / 1ps

module bernoulli_sampler(input wire clk, input wire rst,
  output wire [7:0] sample_z, output wire z_valid, output wire ber_eval_tick, binary_gaussian_fifo_empty);
    
    wire [3:0] k; assign k = 4'b1010;
    
    wire write_binary_gaussian_fifo_enable;
    wire [4:0] binary_gaussian_fifo_counter; 
    wire binary_gaussian_fifo_full;
    // wire binary_gaussian_fifo_empty;
    wire [3:0] sample_x_input; wire sample_x_valid;
    wire [3:0] sample_x_output;
    wire binary_gaussian_sampler_en;

  //  wire bernoulli_evaluation_enable;       
    wire z_sign;
    // uniform rng sampler
       
    wire bernoulli_trial_is_valid;
       
    wire is_ber_eval_init;
    control_fsm FSM(clk, rst, is_ber_eval_init); 
    wire [3:0] sample_y_0;
    wire [3:0] sample_y_output;
    wire accept_y;   
    wire uniform_sampler_en;
    Trivium #(4)
    Trivium_unrolled_4bits(clk,rst, uniform_sampler_en && ~binary_gaussian_fifo_empty,  80'hd063bf3ed71a32312f91,
    80'h24b36abdabc0c333aef1, sample_y_0);
    
    Trivium #(1)
    Trivium_1_bit(clk,rst, accept_y,  80'h6b4472f5c89393f12319,
    80'hb21b3f8f65afd751475b, z_sign);
    
    assign accept_y = (sample_y_0 < k) && uniform_sampler_en;
    //subsampler_FSM finite_state_machine_for_uniform_sampling(clk, rst, uniform_sampler_fifo_full, uniform_sampler_en);
//(input wire clk, rst,input wire [3:0] buf_in, output reg [3:0] buf_out, input wire wr_en, input wire rd_en, output reg buf_empty, output reg buf_full, output reg [BUF_WIDTH :0]  fifo_counter );    
    
    assign sample_y_output = z_sign == 1 ?  sample_y_0 : sample_y_0 + 1;  // TODO: needs to change, add FIFO and accept if value is less than K   
       
    binaryGaussian_sampler bingau_sampler(clk, rst, binary_gaussian_sampler_en, {sample_x_valid, sample_x_input});    
    assign write_binary_gaussian_fifo_enable = sample_x_valid & binary_gaussian_sampler_en;
    fifo_4bit #(.BUF_WIDTH(4)) FIFO_QUEUE_2(clk, rst, sample_x_input, sample_x_output, write_binary_gaussian_fifo_enable, accept_y, binary_gaussian_fifo_empty, binary_gaussian_fifo_full, binary_gaussian_fifo_counter);
    subsampler_FSM finite_state_machine_for_binary_gaussian_sampling(clk, rst, binary_gaussian_fifo_full, binary_gaussian_sampler_en);     
    
   wire bernoulli_trial_accept;    
        
   wire [6:0] kx_plus_y;
    
   wire [4:0] j_div_k_sq_integral_part; 
   wire [6:0] j_mod_k_sq_fractional_part;
    wire [4:0] addr_for_integral_part;
   
   compute_module computation_module(sample_x_output, sample_y_output, k, kx_plus_y, addr_for_integral_part, j_mod_k_sq_fractional_part);    

    ber_eval_module evaluate_bernoulli_var(.clk(clk), .rst(rst), .en(accept_y || is_ber_eval_init), 
     .j_div_k_sq_integral_part(j_div_k_sq_integral_part), .j_mod_k_sq_fractional_part(j_mod_k_sq_fractional_part), .ber_trial_accept(bernoulli_trial_accept)); // change to ber_accept
     
    integral_table get_integral_part(addr_for_integral_part, j_div_k_sq_integral_part);    
    activate_uniform_sampler_fsm control_fsm(.clk(clk), .rst(rst),
     .binary_gaussian_fifo_empty(binary_gaussian_fifo_empty),
     .binary_gaussian_fifo_full(binary_gaussian_fifo_full),
     .sampler_en(uniform_sampler_en));
         
    assign bernoulli_trial_is_valid = bernoulli_trial_accept && accept_y;
    assign z_valid = bernoulli_trial_is_valid; 
    assign sample_z = {z_sign, kx_plus_y};    
    assign ber_eval_tick = accept_y;
endmodule
