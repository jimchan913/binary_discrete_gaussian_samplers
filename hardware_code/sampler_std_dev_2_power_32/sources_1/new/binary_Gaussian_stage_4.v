`timescale 1ns / 1ps
module binary_Gaussian_stage_4(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);
    wire [4:0] pipelined_input_binary_gaussian_result;
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_25, pr_rndbits_prec_26, pr_rndbits_prec_27, pr_rndbits_prec_28, pr_rndbits_prec_29, pr_rndbits_prec_30, pr_rndbits_prec_31, pr_rndbits_prec_32;
    wire [4:0] rndbits_prec_25, rndbits_prec_26, rndbits_prec_27, rndbits_prec_28, rndbits_prec_29,
     rndbits_prec_30, rndbits_prec_31, rndbits_prec_32;

    
    wire [4:0] cc_5;
    wire [4:0] truth_value_5 = 5'b10101; // 5
    extend_to_5bits mux_25(rndbits_8[0], rndbits_prec_25);
    extend_to_5bits mux_26(rndbits_8[1], rndbits_prec_26);
    extend_to_5bits mux_27(rndbits_8[2], rndbits_prec_27);
    extend_to_5bits mux_28(rndbits_8[3], rndbits_prec_28);
    extend_to_5bits mux_29(rndbits_8[4], rndbits_prec_29);
    extend_to_5bits mux_30(rndbits_8[5], rndbits_prec_30);
    extend_to_5bits mux_31(rndbits_8[6], rndbits_prec_31);
    extend_to_5bits mux_32(rndbits_8[7], rndbits_prec_32);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];                
assign pr_rndbits_prec_25 = pr_rndbits_init & rndbits_prec_25;
assign pr_rndbits_prec_26 = pr_rndbits_prec_25 & rndbits_prec_26;
assign pr_rndbits_prec_27 = pr_rndbits_prec_26 & rndbits_prec_27;
assign pr_rndbits_prec_28 = pr_rndbits_prec_27 & rndbits_prec_28;
assign pr_rndbits_prec_29 = pr_rndbits_prec_28 & rndbits_prec_29;
assign pr_rndbits_prec_30 = pr_rndbits_prec_29 & rndbits_prec_30;
assign pr_rndbits_prec_31 = pr_rndbits_prec_30 & rndbits_prec_31;
assign pr_rndbits_prec_32 = pr_rndbits_prec_31 & rndbits_prec_32;
 
    assign cc_5 = pr_rndbits_prec_25 & ~rndbits_prec_26;

     assign pipelined_input_binary_gaussian_result = pipelined_input_data[9:5];

    assign pipelined_binary_gaussian_result =
            (cc_5 & truth_value_5) | ((~cc_5) & pipelined_input_binary_gaussian_result);   
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_32};                        
endmodule
