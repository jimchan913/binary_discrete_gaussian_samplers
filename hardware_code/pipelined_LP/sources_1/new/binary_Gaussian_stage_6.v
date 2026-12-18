`timescale 1ns / 1ps
module binary_Gaussian_stage_6(input wire [7:0] rndbits_8, input wire [9:0] pipelined_input_data,output wire [9:0] pipelined_data);

    wire [4:0] pr_rndbits_init;
    wire [4:0] pr_rndbits_prec_41,pr_rndbits_prec_42, pr_rndbits_prec_43, pr_rndbits_prec_44, pr_rndbits_prec_45, pr_rndbits_prec_46, pr_rndbits_prec_47, pr_rndbits_prec_48;
    wire [4:0] rndbits_prec_41, rndbits_prec_42, rndbits_prec_43, rndbits_prec_44, rndbits_prec_45, rndbits_prec_46, rndbits_prec_47,
     rndbits_prec_48;

    extend_to_5bits mux_41(rndbits_8[0], rndbits_prec_41);
    extend_to_5bits mux_42(rndbits_8[1], rndbits_prec_42);
    extend_to_5bits mux_43(rndbits_8[2], rndbits_prec_43);
    extend_to_5bits mux_44(rndbits_8[3], rndbits_prec_44);
    extend_to_5bits mux_45(rndbits_8[4], rndbits_prec_45);
    extend_to_5bits mux_46(rndbits_8[5], rndbits_prec_46);
    extend_to_5bits mux_47(rndbits_8[6], rndbits_prec_47);
    extend_to_5bits mux_48(rndbits_8[7], rndbits_prec_48);
    
    assign pr_rndbits_init = pipelined_input_data[4:0];                  
    assign pr_rndbits_prec_41 = pr_rndbits_init & rndbits_prec_41;
    assign pr_rndbits_prec_42 = pr_rndbits_prec_41 & rndbits_prec_42;
    assign pr_rndbits_prec_43 = pr_rndbits_prec_42 & rndbits_prec_43;
    assign pr_rndbits_prec_44 = pr_rndbits_prec_43 & rndbits_prec_44;
    assign pr_rndbits_prec_45 = pr_rndbits_prec_44 & rndbits_prec_45;
    assign pr_rndbits_prec_46 = pr_rndbits_prec_45 & rndbits_prec_46;
    assign pr_rndbits_prec_47 = pr_rndbits_prec_46 & rndbits_prec_47;
    assign pr_rndbits_prec_48 = pr_rndbits_prec_47 & rndbits_prec_48;


    assign pipelined_data = {pipelined_input_data[9:5], pr_rndbits_prec_48};                        
endmodule
