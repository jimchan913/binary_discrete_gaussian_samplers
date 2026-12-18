`timescale 1ns / 1ps
module binary_Gaussian_stage_7(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);
    wire [4:0] pipelined_input_binary_gaussian_result;
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_49, pr_rndbits_prec_50, pr_rndbits_prec_51, pr_rndbits_prec_52, pr_rndbits_prec_53, pr_rndbits_prec_54, pr_rndbits_prec_55, pr_rndbits_prec_56;
    wire [4:0]  rndbits_prec_49, rndbits_prec_50, rndbits_prec_51, rndbits_prec_52, rndbits_prec_53, rndbits_prec_54, rndbits_prec_55, rndbits_prec_56;

    wire [4:0] cc_7;
    wire [4:0] truth_value_7 = 5'b10111; // 7
    extend_to_5bits mux_49(rndbits_8[0], rndbits_prec_49);
    extend_to_5bits mux_50(rndbits_8[1], rndbits_prec_50);
    extend_to_5bits mux_51(rndbits_8[2], rndbits_prec_51);
    extend_to_5bits mux_52(rndbits_8[3], rndbits_prec_52);
    extend_to_5bits mux_53(rndbits_8[4], rndbits_prec_53);
    extend_to_5bits mux_54(rndbits_8[5], rndbits_prec_54);
    extend_to_5bits mux_55(rndbits_8[6], rndbits_prec_55);
    extend_to_5bits mux_56(rndbits_8[7], rndbits_prec_56);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];                   
    assign pr_rndbits_prec_49 = pr_rndbits_init & rndbits_prec_49;
    assign pr_rndbits_prec_50 = pr_rndbits_prec_49 & rndbits_prec_50;
    assign pr_rndbits_prec_51 = pr_rndbits_prec_50 & rndbits_prec_51;
    assign pr_rndbits_prec_52 = pr_rndbits_prec_51 & rndbits_prec_52;
    assign pr_rndbits_prec_53 = pr_rndbits_prec_52 & rndbits_prec_53;
    assign pr_rndbits_prec_54 = pr_rndbits_prec_53 & rndbits_prec_54;
    assign pr_rndbits_prec_55 = pr_rndbits_prec_54 & rndbits_prec_55;
    assign pr_rndbits_prec_56 = pr_rndbits_prec_55 & rndbits_prec_56;

    assign cc_7 = pr_rndbits_init & ~rndbits_prec_49;
    assign pipelined_input_binary_gaussian_result = pipelined_input_data[9:5];

    assign pipelined_binary_gaussian_result =
            (cc_7 & truth_value_7) | ((~cc_7) & pipelined_input_binary_gaussian_result);   
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_56};                        
endmodule
