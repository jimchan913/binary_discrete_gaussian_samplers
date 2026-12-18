`timescale 1ns / 1ps
module binary_Gaussian_stage_1(input wire [7:0] rndbits_8, output wire [9:0] pipelined_data);
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits_init, pr_rndbits_prec_1, pr_rndbits_prec_2, pr_rndbits_prec_3, pr_rndbits_prec_4, 
    pr_rndbits_prec_5, pr_rndbits_prec_6, pr_rndbits_prec_7, pr_rndbits_prec_8;
    wire [4:0] rndbits_prec_1,rndbits_prec_2,rndbits_prec_3,rndbits_prec_4,rndbits_prec_5,rndbits_prec_6,rndbits_prec_7,rndbits_prec_8;
    
    wire [4:0] cc_0, cc_1, cc_2;
    wire [4:0] truth_value_0 = 5'b10000; // 0
    wire [4:0] truth_value_1 = 5'b10001; // 1
    wire [4:0] truth_value_2 = 5'b10010; // 2
    assign pr_rndbits_init = 5'b11111;
    extend_to_5bits mux1(rndbits_8[0], rndbits_prec_1);
    extend_to_5bits mux2(rndbits_8[1], rndbits_prec_2);   
    extend_to_5bits mux3(rndbits_8[2], rndbits_prec_3);
    extend_to_5bits mux4(rndbits_8[3], rndbits_prec_4);  
    extend_to_5bits mux5(rndbits_8[4], rndbits_prec_5);
    extend_to_5bits mux6(rndbits_8[5], rndbits_prec_6);   
    extend_to_5bits mux7(rndbits_8[6], rndbits_prec_7);
    extend_to_5bits mux8(rndbits_8[7], rndbits_prec_8);
                      
    assign pr_rndbits_prec_1 = pr_rndbits_init & rndbits_prec_1;
    assign pr_rndbits_prec_2 = pr_rndbits_prec_1 & rndbits_prec_2;
    assign pr_rndbits_prec_3 = pr_rndbits_prec_2 & rndbits_prec_3;
    assign pr_rndbits_prec_4 = pr_rndbits_prec_3 & rndbits_prec_4;
    assign pr_rndbits_prec_5 = pr_rndbits_prec_4 & rndbits_prec_5;
    assign pr_rndbits_prec_6 = pr_rndbits_prec_5 & rndbits_prec_6;
    assign pr_rndbits_prec_7 = pr_rndbits_prec_6 & rndbits_prec_7;
    assign pr_rndbits_prec_8 = pr_rndbits_prec_7 & rndbits_prec_8;
 
    assign cc_0 = pr_rndbits_init & ~rndbits_prec_1;
    assign cc_1 = pr_rndbits_prec_1 & ~rndbits_prec_2;    
    assign cc_2 = pr_rndbits_prec_4 & ~rndbits_prec_5;
    assign pipelined_binary_gaussian_result =
               (cc_2 & truth_value_2) | ((~cc_2) & ((cc_1 & truth_value_1)
                  | ((~cc_1) & ((cc_0 & truth_value_0) | ((~cc_0) & 5'b00000)))));                  
    assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_prec_8};                        
endmodule
