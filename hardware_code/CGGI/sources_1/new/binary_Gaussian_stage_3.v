`timescale 1ns / 1ps
module binary_Gaussian_stage_3(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);
    wire [4:0] pipelined_input_binary_gaussian_result;
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init;
    wire [4:0]  pr_rndbits_prec_17, 
    pr_rndbits_prec_18, pr_rndbits_prec_19, pr_rndbits_prec_20, pr_rndbits_prec_21, pr_rndbits_prec_22, pr_rndbits_prec_23, pr_rndbits_prec_24;
    wire [4:0]  rndbits_prec_17, rndbits_prec_18, rndbits_prec_19,
     rndbits_prec_20, rndbits_prec_21, rndbits_prec_22, rndbits_prec_23, rndbits_prec_24;

    
    wire [4:0] cc_4;
    wire [4:0] truth_value_4 = 5'b10100; // 4
    extend_to_5bits mux_16(rndbits_8[0], rndbits_prec_17);
    extend_to_5bits mux_17(rndbits_8[1], rndbits_prec_18);
    extend_to_5bits mux_18(rndbits_8[2], rndbits_prec_19);
    extend_to_5bits mux_19(rndbits_8[3], rndbits_prec_20);
    extend_to_5bits mux_20(rndbits_8[4], rndbits_prec_21);
    extend_to_5bits mux_21(rndbits_8[5], rndbits_prec_22);
    extend_to_5bits mux_22(rndbits_8[6], rndbits_prec_23);
    extend_to_5bits mux_23(rndbits_8[7], rndbits_prec_24);
    
 assign pr_rndbits_init = pipelined_input_data[4:0];                    
assign pr_rndbits_prec_17 = pr_rndbits_init & rndbits_prec_17;
assign pr_rndbits_prec_18 = pr_rndbits_prec_17 & rndbits_prec_18;
assign pr_rndbits_prec_19 = pr_rndbits_prec_18 & rndbits_prec_19;
assign pr_rndbits_prec_20 = pr_rndbits_prec_19 & rndbits_prec_20;
assign pr_rndbits_prec_21 = pr_rndbits_prec_20 & rndbits_prec_21;
assign pr_rndbits_prec_22 = pr_rndbits_prec_21 & rndbits_prec_22;
assign pr_rndbits_prec_23 = pr_rndbits_prec_22 & rndbits_prec_23;
assign pr_rndbits_prec_24 = pr_rndbits_prec_23 & rndbits_prec_24;
 
    assign cc_4 = pr_rndbits_init & ~rndbits_prec_17;

     assign pipelined_input_binary_gaussian_result = pipelined_input_data[9:5];

    assign pipelined_binary_gaussian_result =
            (cc_4 & truth_value_4) | ((~cc_4) & pipelined_input_binary_gaussian_result);   
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_24};                        
endmodule
