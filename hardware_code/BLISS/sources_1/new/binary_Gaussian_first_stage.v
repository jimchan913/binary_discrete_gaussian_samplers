`timescale 1ns / 1ps

module binary_Gaussian_first_stage(input wire [15:0] rndbits_16, output wire [9:0] pipelined_data);
    wire [4:0] pipelined_binary_gaussian_result;
    wire [4:0] pr_rndbits;
    wire [4:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4,
               pr_rndbits_intermediate_5, pr_rndbits_intermediate_6, pr_rndbits_intermediate_7,
               pr_rndbits_intermediate_8, pr_rndbits_intermediate_9, pr_rndbits_intermediate_10, pr_rndbits_intermediate_11,
               pr_rndbits_intermediate_12, pr_rndbits_intermediate_13, pr_rndbits_intermediate_14, pr_rndbits_intermediate_15, pr_rndbits_intermediate_16;
    wire [4:0] rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5, rndbits_subpart_6, rndbits_subpart_7, rndbits_subpart_8,
                rndbits_subpart_9,rndbits_subpart_10, rndbits_subpart_11, rndbits_subpart_12,
                rndbits_subpart_13, rndbits_subpart_14, rndbits_subpart_15, rndbits_subpart_16;
    wire [4:0] cc_1, cc_2, cc_3, cc_4, cc_5, cc_6, cc_7, cc_8, cc_9, cc_10, cc_11, cc_12, cc_13, cc_14, cc_15, cc_16; 
   /* wire [4:0] truth_value_1, truth_value_2, truth_value_3, truth_value_4,
     truth_value_5, truth_value_6, truth_value_7, truth_value_8,
     truth_value_9, truth_value_10, truth_value_11, truth_value_12,
     truth_value_13, truth_value_14, truth_value_15, truth_value_16;
*/
   wire [4:0] truth_value_1 = 5'b10000; // 0
   wire [4:0] truth_value_2 = 5'b10001; // 1
   wire [4:0] truth_value_3 = 5'b00000; // 2
   wire [4:0] truth_value_4 = 5'b00000; // 3
   wire [4:0] truth_value_5 = 5'b10010; // 4
   wire [4:0] truth_value_6 = 5'b00000; // 5
   wire [4:0] truth_value_7 = 5'b00000; // 6
   wire [4:0] truth_value_8 = 5'b00000; // 7
   wire [4:0] truth_value_9 = 5'b00000; // 8
   wire [4:0] truth_value_10 = 5'b10011; // 9
   wire [4:0] truth_value_11 = 5'b00000; // 10
   wire [4:0] truth_value_12 = 5'b00000; // 11
   wire [4:0] truth_value_13 = 5'b00000; // 12
   wire [4:0] truth_value_14 = 5'b00000; // 13
   wire [4:0] truth_value_15 = 5'b00000; // 14  
   wire [4:0] truth_value_16 = 5'b00000; // 15

   
   extend_to_5bits mux_1(rndbits_16[0], rndbits_subpart_1);
   extend_to_5bits mux_2(rndbits_16[1], rndbits_subpart_2);   
   extend_to_5bits mux_3(rndbits_16[2], rndbits_subpart_3);
   extend_to_5bits mux_4(rndbits_16[3], rndbits_subpart_4);
   extend_to_5bits mux_5(rndbits_16[4], rndbits_subpart_5);   
   extend_to_5bits mux_6(rndbits_16[5], rndbits_subpart_6);         
   extend_to_5bits mux_7(rndbits_16[6], rndbits_subpart_7);
   extend_to_5bits mux_8(rndbits_16[7], rndbits_subpart_8);   
   extend_to_5bits mux_9(rndbits_16[8], rndbits_subpart_9);
   extend_to_5bits mux_10(rndbits_16[9], rndbits_subpart_10);
   extend_to_5bits mux_11(rndbits_16[10], rndbits_subpart_11);   
   extend_to_5bits mux_12(rndbits_16[11], rndbits_subpart_12);       
   extend_to_5bits mux_13(rndbits_16[12], rndbits_subpart_13);
   extend_to_5bits mux_14(rndbits_16[13], rndbits_subpart_14);
   extend_to_5bits mux_15(rndbits_16[14], rndbits_subpart_15);   
   extend_to_5bits mux_16(rndbits_16[15], rndbits_subpart_16);   
       
     assign pr_rndbits = 5'b11111;
     assign pr_rndbits_intermediate_1 = pr_rndbits & rndbits_subpart_1;
     assign pr_rndbits_intermediate_2 = pr_rndbits_intermediate_1 & rndbits_subpart_2;   
     assign pr_rndbits_intermediate_3 = pr_rndbits_intermediate_2 & rndbits_subpart_3;
     assign pr_rndbits_intermediate_4 = pr_rndbits_intermediate_3 & rndbits_subpart_4;    
     assign pr_rndbits_intermediate_5 = pr_rndbits_intermediate_4 & rndbits_subpart_5;         
     assign pr_rndbits_intermediate_6 = pr_rndbits_intermediate_5 & rndbits_subpart_6;
     assign pr_rndbits_intermediate_7 = pr_rndbits_intermediate_6 & rndbits_subpart_7;     
     assign pr_rndbits_intermediate_8 = pr_rndbits_intermediate_7 & rndbits_subpart_8;
     assign pr_rndbits_intermediate_9 = pr_rndbits_intermediate_8 & rndbits_subpart_9;   
     assign pr_rndbits_intermediate_10 = pr_rndbits_intermediate_9 & rndbits_subpart_10;
     assign pr_rndbits_intermediate_11 = pr_rndbits_intermediate_10 & rndbits_subpart_11;    
     assign pr_rndbits_intermediate_12 = pr_rndbits_intermediate_11 & rndbits_subpart_12;         
     assign pr_rndbits_intermediate_13 = pr_rndbits_intermediate_12 & rndbits_subpart_13;
     assign pr_rndbits_intermediate_14 = pr_rndbits_intermediate_13 & rndbits_subpart_14; 
     assign pr_rndbits_intermediate_15 = pr_rndbits_intermediate_14 & rndbits_subpart_15;  
     assign pr_rndbits_intermediate_16 = pr_rndbits_intermediate_15 & rndbits_subpart_16;                  
     assign cc_1 = pr_rndbits & ~rndbits_subpart_1;
     assign cc_2 = pr_rndbits_intermediate_1 & ~rndbits_subpart_2;     
     assign cc_3 = pr_rndbits_intermediate_2 & ~rndbits_subpart_3;     
     assign cc_4 = pr_rndbits_intermediate_3 & ~rndbits_subpart_4;     
     assign cc_5 = pr_rndbits_intermediate_4 & ~rndbits_subpart_5;   
     assign cc_6 = pr_rndbits_intermediate_5 & ~rndbits_subpart_6;   
     assign cc_7 = pr_rndbits_intermediate_6 & ~rndbits_subpart_7;  
     assign cc_8 = pr_rndbits_intermediate_7 & ~rndbits_subpart_8;               
     assign cc_9 = pr_rndbits_intermediate_8 & ~rndbits_subpart_9;
     assign cc_10 = pr_rndbits_intermediate_9 & ~rndbits_subpart_10;     
     assign cc_11 = pr_rndbits_intermediate_10 & ~rndbits_subpart_11;     
     assign cc_12 = pr_rndbits_intermediate_11 & ~rndbits_subpart_12;     
     assign cc_13 = pr_rndbits_intermediate_12 & ~rndbits_subpart_13;   
     assign cc_14 = pr_rndbits_intermediate_13 & ~rndbits_subpart_14;   
     assign cc_15 = pr_rndbits_intermediate_14 & ~rndbits_subpart_15;  
     assign cc_16 = pr_rndbits_intermediate_15 & ~rndbits_subpart_16;     
     
     assign pipelined_binary_gaussian_result = 
                 (cc_16 & truth_value_16) | ((~cc_16) & ((cc_15 & truth_value_15) | ((~cc_15) & ((cc_14 & truth_value_14)                    
                 | ((~cc_14) & ((cc_13 & truth_value_13) | ((~cc_13) & ((cc_12 & truth_value_12) | ((~cc_12) & ((cc_11 & truth_value_11)            
                 | ((~cc_11) & ((cc_10 & truth_value_10) | ((~cc_10) & ((cc_9 & truth_value_9) | ((~cc_9) & ((cc_8 & truth_value_8)
                 | ((~cc_8) & ((cc_7 & truth_value_7) | ((~cc_7) & ((cc_6 & truth_value_6) | ((~cc_6) & ((cc_5 & truth_value_5)                     
                 | ((~cc_5) & ((cc_4 & truth_value_4) | ((~cc_4) & ((cc_3 & truth_value_3) | ((~cc_3) & ((cc_2 & truth_value_2)
                  | ((~cc_2) & ((cc_1 & truth_value_1) | ((~cc_1) & 5'b00000)))))))))))))))))))))))))))))));  
    
     assign pipelined_data = {pipelined_binary_gaussian_result, pr_rndbits_intermediate_16};       
                                 
endmodule
