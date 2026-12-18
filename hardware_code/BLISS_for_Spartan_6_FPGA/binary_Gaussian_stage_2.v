`timescale 1ns / 1ps
module binary_Gaussian_stage_2(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);
    wire [4:0] pipelined_input_binary_gaussian_result;
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_9, pr_rndbits_prec_10, 
    pr_rndbits_prec_11, pr_rndbits_prec_12, pr_rndbits_prec_13, pr_rndbits_prec_14, pr_rndbits_prec_15, pr_rndbits_prec_16;
    wire [4:0] rndbits_prec_9,
     rndbits_prec_10, rndbits_prec_11, rndbits_prec_12, rndbits_prec_13, rndbits_prec_14, rndbits_prec_15, rndbits_prec_16;
    
    wire [4:0] cc_3;
    wire [4:0] truth_value_3 = 5'b10011; // 3
    extend_to_5bits mux1(rndbits_8[0], rndbits_prec_9);
    extend_to_5bits mux2(rndbits_8[1], rndbits_prec_10);   
    extend_to_5bits mux3(rndbits_8[2], rndbits_prec_11);
    extend_to_5bits mux4(rndbits_8[3], rndbits_prec_12);  
    extend_to_5bits mux5(rndbits_8[4], rndbits_prec_13);
    extend_to_5bits mux6(rndbits_8[5], rndbits_prec_14);   
    extend_to_5bits mux7(rndbits_8[6], rndbits_prec_15);
    extend_to_5bits mux8(rndbits_8[7], rndbits_prec_16);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];                  
    assign pr_rndbits_prec_9 = pr_rndbits_init & rndbits_prec_9;
    assign pr_rndbits_prec_10 = pr_rndbits_prec_9 & rndbits_prec_10;
    assign pr_rndbits_prec_11 = pr_rndbits_prec_10 & rndbits_prec_11;
    assign pr_rndbits_prec_12 = pr_rndbits_prec_11 & rndbits_prec_12;
    assign pr_rndbits_prec_13 = pr_rndbits_prec_12 & rndbits_prec_13;
    assign pr_rndbits_prec_14 = pr_rndbits_prec_13 & rndbits_prec_14;
    assign pr_rndbits_prec_15 = pr_rndbits_prec_14 & rndbits_prec_15;
    assign pr_rndbits_prec_16 = pr_rndbits_prec_15 & rndbits_prec_16;
 
    assign cc_3 = pr_rndbits_prec_9 & ~rndbits_prec_10;

     assign pipelined_input_binary_gaussian_result = pipelined_input_data[9:5];

    assign pipelined_binary_gaussian_result =
            (cc_3 & truth_value_3) | ((~cc_3) & pipelined_input_binary_gaussian_result);   
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_16};                        
endmodule
