`timescale 1ns / 1ps
module ber_eval_stage_4(input wire clk, rst, en,  input wire [7:0] pipelined_input_data, output wire [3:0] pipelined_ber_result);
    wire [3:0] pr_rndbits_init;
    wire [3:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4,
		pr_rndbits_intermediate_5, pr_rndbits_intermediate_6, pr_rndbits_intermediate_7,
		pr_rndbits_intermediate_8, pr_rndbits_intermediate_9, pr_rndbits_intermediate_10;
   
    wire [3:0] rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5, rndbits_subpart_6, rndbits_subpart_7, rndbits_subpart_8, rndbits_subpart_9, rndbits_subpart_10, rndbits_subpart_11, rndbits_subpart_12;
    wire [3:0] cc_1, cc_2, cc_3, cc_4, cc_5, cc_6, cc_7, cc_8, cc_9, cc_10, cc_11;
    wire [3:0]bernoulli_boolvector_1, bernoulli_boolvector_2, bernoulli_boolvector_3, bernoulli_boolvector_4,
		bernoulli_boolvector_5, bernoulli_boolvector_6, bernoulli_boolvector_7, bernoulli_boolvector_8, bernoulli_boolvector_9, bernoulli_boolvector_10, bernoulli_boolvector_11;
        

    wire [43:0] rndbits_44;
    Bivium #(44) 
    unrolled_bivium_44(clk, rst,en, 80'h5c7d83f53af1898f07c7, 80'h005e0e62871e48b2206b, rndbits_44);           

     assign rndbits_subpart_1 = rndbits_44[3:0];
     assign rndbits_subpart_2 = rndbits_44[7:4];
     assign rndbits_subpart_3 = rndbits_44[11:8];  
     assign rndbits_subpart_4 = rndbits_44[15:12];
     assign rndbits_subpart_5 = rndbits_44[19:16];
     assign rndbits_subpart_6 = rndbits_44[23:20];
     assign rndbits_subpart_7 = rndbits_44[27:24];  
     assign rndbits_subpart_8 = rndbits_44[31:28];   
     assign rndbits_subpart_9 = rndbits_44[35:32];    
     assign rndbits_subpart_10 = rndbits_44[39:36];
     assign rndbits_subpart_11 = rndbits_44[43:40];    
           
assign bernoulli_boolvector_1 = 4'b1010;
assign bernoulli_boolvector_2 = 4'b0111;
assign bernoulli_boolvector_3 = 4'b0100;
assign bernoulli_boolvector_4 = 4'b1010;
assign bernoulli_boolvector_5 = 4'b1101;
assign bernoulli_boolvector_6 = 4'b1000;
assign bernoulli_boolvector_7 = 4'b0010;
assign bernoulli_boolvector_8 = 4'b1100;
assign bernoulli_boolvector_9 = 4'b1100;
assign bernoulli_boolvector_10 = 4'b1111;
assign bernoulli_boolvector_11 = 4'b1001;
     
     assign pr_rndbits_init =  pipelined_input_data[3:0];
     assign pr_rndbits_intermediate_1 = pr_rndbits_init & rndbits_subpart_1;
     assign pr_rndbits_intermediate_2 = pr_rndbits_intermediate_1 & rndbits_subpart_2;   
     assign pr_rndbits_intermediate_3 = pr_rndbits_intermediate_2 & rndbits_subpart_3;
     assign pr_rndbits_intermediate_4 = pr_rndbits_intermediate_3 & rndbits_subpart_4;    
     assign pr_rndbits_intermediate_5 = pr_rndbits_intermediate_4 & rndbits_subpart_5;         
     assign pr_rndbits_intermediate_6 = pr_rndbits_intermediate_5 & rndbits_subpart_6;
     assign pr_rndbits_intermediate_7 = pr_rndbits_intermediate_6 & rndbits_subpart_7;     
     assign pr_rndbits_intermediate_8 = pr_rndbits_intermediate_7 & rndbits_subpart_8;     
     assign pr_rndbits_intermediate_9 = pr_rndbits_intermediate_8 & rndbits_subpart_9;
     assign pr_rndbits_intermediate_10 = pr_rndbits_intermediate_9 & rndbits_subpart_10;
                                
     assign cc_1 = pr_rndbits_init & ~rndbits_subpart_1;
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
     assign 
        pipelined_ber_result =		
          (cc_11 & bernoulli_boolvector_11)            
                 | ((~cc_11) & ((cc_10 & bernoulli_boolvector_10) | ((~cc_10) & ((cc_9 & bernoulli_boolvector_9) | ((~cc_9) & ((cc_8 & bernoulli_boolvector_8)
                 | ((~cc_8) & ((cc_7 & bernoulli_boolvector_7) | ((~cc_7) & ((cc_6 & bernoulli_boolvector_6) | ((~cc_6) & ((cc_5 & bernoulli_boolvector_5)                     
                 | ((~cc_5) & ((cc_4 & bernoulli_boolvector_4) | ((~cc_4) & ((cc_3 & bernoulli_boolvector_3) | ((~cc_3) & ((cc_2 & bernoulli_boolvector_2)
                  | ((~cc_2) & ((cc_1 & bernoulli_boolvector_1) | ((~cc_1) & pipelined_input_data[7:4])))))))))))))))))))));                      
endmodule
