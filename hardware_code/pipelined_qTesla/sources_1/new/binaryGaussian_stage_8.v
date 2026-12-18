`timescale 1ns / 1ps
module binary_Gaussian_stage_8(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);

    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_57, pr_rndbits_prec_58, pr_rndbits_prec_59, 
    pr_rndbits_prec_60, pr_rndbits_prec_61, pr_rndbits_prec_62, pr_rndbits_prec_63, pr_rndbits_prec_64;
    wire [4:0] rndbits_prec_57, rndbits_prec_58, rndbits_prec_59,
     rndbits_prec_60, rndbits_prec_61, rndbits_prec_62, rndbits_prec_63, rndbits_prec_64;

    extend_to_5bits mux_57(rndbits_8[0], rndbits_prec_57);
    extend_to_5bits mux_58(rndbits_8[1], rndbits_prec_58);
    extend_to_5bits mux_59(rndbits_8[2], rndbits_prec_59);
    extend_to_5bits mux_60(rndbits_8[3], rndbits_prec_60);
    extend_to_5bits mux_61(rndbits_8[4], rndbits_prec_61);
    extend_to_5bits mux_62(rndbits_8[5], rndbits_prec_62);
    extend_to_5bits mux_63(rndbits_8[6], rndbits_prec_63);
    extend_to_5bits mux_64(rndbits_8[7], rndbits_prec_64);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];               
    assign pr_rndbits_prec_57 = pr_rndbits_init & rndbits_prec_57;
    assign pr_rndbits_prec_58 = pr_rndbits_prec_57 & rndbits_prec_58;
    assign pr_rndbits_prec_59 = pr_rndbits_prec_58 & rndbits_prec_59;
    assign pr_rndbits_prec_60 = pr_rndbits_prec_59 & rndbits_prec_60;
    assign pr_rndbits_prec_61 = pr_rndbits_prec_60 & rndbits_prec_61;
    assign pr_rndbits_prec_62 = pr_rndbits_prec_61 & rndbits_prec_62;
    assign pr_rndbits_prec_63 = pr_rndbits_prec_62 & rndbits_prec_63;
    assign pr_rndbits_prec_64 = pr_rndbits_prec_63 & rndbits_prec_64;


    assign pipelined_data = {pipelined_input_data[9:5], pr_rndbits_prec_64};                        
endmodule
