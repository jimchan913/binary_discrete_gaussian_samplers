`timescale 1ns / 1ps
module ber_eval_stage_3(input wire clk, rst, en,  input wire [13:0] pipelined_input_data, output wire [13:0] pipelined_data);
    wire [6:0] pipelined_ber_result;
    wire [6:0] pr_rndbits_init;
    wire [6:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4,
		pr_rndbits_intermediate_5, pr_rndbits_intermediate_6, pr_rndbits_intermediate_7,
		pr_rndbits_intermediate_8, pr_rndbits_intermediate_9, pr_rndbits_intermediate_10, pr_rndbits_intermediate_11, pr_rndbits_intermediate_12;
   
    wire [6:0] rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5, rndbits_subpart_6, rndbits_subpart_7, rndbits_subpart_8, rndbits_subpart_9, rndbits_subpart_10, rndbits_subpart_11, rndbits_subpart_12;
    wire [6:0] cc_1, cc_2, cc_3, cc_4, cc_5, cc_6, cc_7, cc_8, cc_9, cc_10, cc_11, cc_12;
    wire [6:0]bernoulli_boolvector_1, bernoulli_boolvector_2, bernoulli_boolvector_3, bernoulli_boolvector_4,
		bernoulli_boolvector_5, bernoulli_boolvector_6, bernoulli_boolvector_7, bernoulli_boolvector_8, bernoulli_boolvector_9, bernoulli_boolvector_10, bernoulli_boolvector_11, bernoulli_boolvector_12;
        

    wire [83:0] rndbits_84;
    Trivium #(84) 
    unrolled_bivium_48(clk, rst,en, 80'hea6486fd52046c4b2a0b, 80'h64fa668e93d0ab2ce9bc, rndbits_84);           

     assign rndbits_subpart_1 = rndbits_84[6:0];
     assign rndbits_subpart_2 = rndbits_84[13:7];
     assign rndbits_subpart_3 = rndbits_84[20:14];
     assign rndbits_subpart_4 = rndbits_84[27:21];
     assign rndbits_subpart_5 = rndbits_84[34:28];
     assign rndbits_subpart_6 = rndbits_84[41:35];
     assign rndbits_subpart_7 = rndbits_84[48:42];
     assign rndbits_subpart_8 = rndbits_84[55:49];     
     assign rndbits_subpart_9 = rndbits_84[62:56];
     assign rndbits_subpart_10 = rndbits_84[71:63];
     assign rndbits_subpart_11 = rndbits_84[76:72];
     assign rndbits_subpart_12 = rndbits_84[83:77];
           
assign bernoulli_boolvector_1 = 7'b1010000;
assign bernoulli_boolvector_2 = 7'b1111001;
assign bernoulli_boolvector_3 = 7'b0011100;
assign bernoulli_boolvector_4 = 7'b0111010;
assign bernoulli_boolvector_5 = 7'b0101011;
assign bernoulli_boolvector_6 = 7'b0101111;
assign bernoulli_boolvector_7 = 7'b0100000;
assign bernoulli_boolvector_8 = 7'b0000101;
assign bernoulli_boolvector_9 = 7'b0011001;
assign bernoulli_boolvector_10 = 7'b1001101;
assign bernoulli_boolvector_11 = 7'b1010100;
assign bernoulli_boolvector_12 = 7'b0011000;
     
     assign pr_rndbits_init =  pipelined_input_data[6:0];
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
     assign pr_rndbits_intermediate_11 = pr_rndbits_intermediate_10 & rndbits_subpart_11;
     assign pr_rndbits_intermediate_12 = pr_rndbits_intermediate_11 & rndbits_subpart_12;
                                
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
     assign cc_12 = pr_rndbits_intermediate_11 & ~rndbits_subpart_12;        
     assign 
        pipelined_ber_result =		
          (cc_12 & bernoulli_boolvector_12) | ((~cc_12) & ((cc_11 & bernoulli_boolvector_11)            
                 | ((~cc_11) & ((cc_10 & bernoulli_boolvector_10) | ((~cc_10) & ((cc_9 & bernoulli_boolvector_9) | ((~cc_9) & ((cc_8 & bernoulli_boolvector_8)
                 | ((~cc_8) & ((cc_7 & bernoulli_boolvector_7) | ((~cc_7) & ((cc_6 & bernoulli_boolvector_6) | ((~cc_6) & ((cc_5 & bernoulli_boolvector_5)                     
                 | ((~cc_5) & ((cc_4 & bernoulli_boolvector_4) | ((~cc_4) & ((cc_3 & bernoulli_boolvector_3) | ((~cc_3) & ((cc_2 & bernoulli_boolvector_2)
                  | ((~cc_2) & ((cc_1 & bernoulli_boolvector_1) | ((~cc_1) & pipelined_input_data[13:7])))))))))))))))))))))));         
     assign pipelined_data = {pipelined_ber_result, pr_rndbits_intermediate_12};              
endmodule
