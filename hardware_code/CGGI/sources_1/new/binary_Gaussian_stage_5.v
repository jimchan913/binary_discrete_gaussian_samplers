`timescale 1ns / 1ps
module binary_Gaussian_stage_5(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);
    wire [4:0] pipelined_input_binary_gaussian_result;
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_33, pr_rndbits_prec_34, pr_rndbits_prec_35, pr_rndbits_prec_36, pr_rndbits_prec_37, pr_rndbits_prec_38, pr_rndbits_prec_39, pr_rndbits_prec_40;
    wire [4:0] rndbits_prec_33, rndbits_prec_34, rndbits_prec_35, rndbits_prec_36, rndbits_prec_37, rndbits_prec_38, rndbits_prec_39,
     rndbits_prec_40;

    wire [4:0] cc_6;
    wire [4:0] truth_value_6 = 5'b10110; // 6
    extend_to_5bits mux_33(rndbits_8[0], rndbits_prec_33);
    extend_to_5bits mux_34(rndbits_8[1], rndbits_prec_34);
    extend_to_5bits mux_35(rndbits_8[2], rndbits_prec_35);
    extend_to_5bits mux_36(rndbits_8[3], rndbits_prec_36);
    extend_to_5bits mux_37(rndbits_8[4], rndbits_prec_37);
    extend_to_5bits mux_38(rndbits_8[5], rndbits_prec_38);
    extend_to_5bits mux_39(rndbits_8[6], rndbits_prec_39);
    extend_to_5bits mux_40(rndbits_8[7], rndbits_prec_40);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];                   
    assign pr_rndbits_prec_33 = pr_rndbits_init & rndbits_prec_33;
    assign pr_rndbits_prec_34 = pr_rndbits_prec_33 & rndbits_prec_34;
    assign pr_rndbits_prec_35 = pr_rndbits_prec_34 & rndbits_prec_35;
    assign pr_rndbits_prec_36 = pr_rndbits_prec_35 & rndbits_prec_36;
    assign pr_rndbits_prec_37 = pr_rndbits_prec_36 & rndbits_prec_37;
    assign pr_rndbits_prec_38 = pr_rndbits_prec_37 & rndbits_prec_38;
    assign pr_rndbits_prec_39 = pr_rndbits_prec_38 & rndbits_prec_39;
    assign pr_rndbits_prec_40 = pr_rndbits_prec_39 & rndbits_prec_40;

    assign cc_6 = pr_rndbits_prec_36 & ~rndbits_prec_37;
    assign pipelined_input_binary_gaussian_result = pipelined_input_data[9:5];

    assign pipelined_binary_gaussian_result =
            (cc_6 & truth_value_6) | ((~cc_6) & pipelined_input_binary_gaussian_result);   
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_40};                        
endmodule
