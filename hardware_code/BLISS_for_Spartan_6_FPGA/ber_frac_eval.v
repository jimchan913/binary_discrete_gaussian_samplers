`timescale 1ns / 1ps

module ber_frac_eval(input wire clk, input wire rst, input wire en, input wire [15:0] j_frac_part,
 output reg ber_eval_done_tick, output wire ber_frac_accept);
    localparam ITERATION_NUM_MINUS_1 = 3;
    reg [1:0] i_reg, i_next;
    reg [15:0] pr_rndbits_reg, pr_rndbits_next;
    reg [15:0] ber_eval_reg, ber_eval_next;
    wire [15:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4, pr_rndbits_intermediate_5, 
                pr_rndbits_intermediate_6, pr_rndbits_intermediate_7, pr_rndbits_intermediate_8, pr_rndbits_intermediate_9,
                pr_rndbits_intermediate_10, pr_rndbits_intermediate_11, pr_rndbits_intermediate_12, pr_rndbits_intermediate_13, pr_rndbits_intermediate_14;
    wire [15:0] rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5, rndbits_subpart_6, rndbits_subpart_7, rndbits_subpart_8, rndbits_subpart_9, rndbits_subpart_10,
                rndbits_subpart_11, rndbits_subpart_12, rndbits_subpart_13, rndbits_subpart_14;
    wire [15:0] cc_1, cc_2, cc_3, cc_4, cc_5, cc_6, cc_7, cc_8, cc_9, cc_10, cc_11, cc_12, cc_13, cc_14;
    wire [15:0] bernoulli_boolvector_1, bernoulli_boolvector_2, bernoulli_boolvector_3, bernoulli_boolvector_4,
		bernoulli_boolvector_5, bernoulli_boolvector_6, bernoulli_boolvector_7, bernoulli_boolvector_8, bernoulli_boolvector_9, 
		bernoulli_boolvector_10, bernoulli_boolvector_11, bernoulli_boolvector_12, bernoulli_boolvector_13, bernoulli_boolvector_14;
    reg [11:0]rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3;
    reg [11:0] rndbits_buffer_1_next, rndbits_buffer_2_next, rndbits_buffer_3_next;       
    
    wire [111:0] rndbits_1; wire [111:0] rndbits_2;

    Bivium #(112)
    unrolled_bivium_1(clk, rst, en, 80'h9320b3a78fa5807148ba, 80'h6fe5e0fc2988ed962d5c, rndbits_1);   
    Bivium #(112)
    unrolled_bivium_2(clk, rst, en, 80'hb3514a3c753890ec9801, 80'hc29dc3c160abeedfaf3c, rndbits_2);


     assign rndbits_subpart_1 = rndbits_1[15:0];
     assign rndbits_subpart_2 = rndbits_1[31:16];
     assign rndbits_subpart_3 = rndbits_1[47:32];
     assign rndbits_subpart_4 = rndbits_1[63:48];
     assign rndbits_subpart_5 = rndbits_1[79:64];
     assign rndbits_subpart_6 = rndbits_1[95:80];
     assign rndbits_subpart_7 = rndbits_1[111:96];
     assign rndbits_subpart_8 = rndbits_2[15:0];     
     assign rndbits_subpart_9 = rndbits_2[31:16];
     assign rndbits_subpart_10 = rndbits_2[47:32];
     assign rndbits_subpart_11 = rndbits_2[63:48];
     assign rndbits_subpart_12 = rndbits_2[79:64];
     assign rndbits_subpart_13 = rndbits_2[95:80];
     assign rndbits_subpart_14 = rndbits_2[111:96];     

     
    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            rndbits_buffer_1 <= 0;
            rndbits_buffer_2 <= 0;
            rndbits_buffer_3 <= 0;     
            pr_rndbits_reg <=  29'b11111111111111111111111111111;          
            i_reg <= 0;
            ber_eval_reg <= 0;
        end
        else 
        begin
            if(en)
            begin
                rndbits_buffer_1 <= rndbits_buffer_1_next;
                rndbits_buffer_2 <= rndbits_buffer_2_next;
                rndbits_buffer_3 <= rndbits_buffer_3_next;                    
                i_reg <= i_next;
                pr_rndbits_reg <= pr_rndbits_next;
                ber_eval_reg <= ber_eval_next;
            end
        end
    end
     assign pr_rndbits_intermediate_1 = pr_rndbits_reg & rndbits_subpart_1;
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
          
     assign cc_1 = pr_rndbits_reg & ~rndbits_subpart_1;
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
    ber_vec_table_1 table_1(i_reg, bernoulli_boolvector_1);
    ber_vec_table_2 table_2(i_reg, bernoulli_boolvector_2);
    ber_vec_table_3 table_3(i_reg, bernoulli_boolvector_3);
    ber_vec_table_4 table_4(i_reg, bernoulli_boolvector_4);             
    ber_vec_table_5 table_5(i_reg, bernoulli_boolvector_5);
    ber_vec_table_6 table_6(i_reg, bernoulli_boolvector_6);
    ber_vec_table_7 table_7(i_reg, bernoulli_boolvector_7);
    ber_vec_table_8 table_8(i_reg, bernoulli_boolvector_8);
    ber_vec_table_9 table_9(i_reg, bernoulli_boolvector_9);           
    ber_vec_table_10 table_10(i_reg, bernoulli_boolvector_10);
    ber_vec_table_11 table_11(i_reg, bernoulli_boolvector_11);
    ber_vec_table_12 table_12(i_reg, bernoulli_boolvector_12);
    ber_vec_table_13 table_13(i_reg, bernoulli_boolvector_13);
    ber_vec_table_14 table_14(i_reg, bernoulli_boolvector_14);   
                        
     always@*
     begin
        if(i_reg == ITERATION_NUM_MINUS_1)
        begin
            ber_eval_done_tick = 1'b1;
            i_next = 0;
            pr_rndbits_next =  29'b11111111111111111111111111111; 
            ber_eval_next = 0;               
        end     
        else 
        begin                
            ber_eval_done_tick = 1'b0;
            i_next = i_reg + 1;  
            pr_rndbits_next = pr_rndbits_intermediate_14;           
            ber_eval_next = 
            (cc_14 & bernoulli_boolvector_14)                    
                 | ((~cc_14) & ((cc_13 & bernoulli_boolvector_13) | ((~cc_13) & ((cc_12 & bernoulli_boolvector_12) | ((~cc_12) & ((cc_11 & bernoulli_boolvector_11)            
                 | ((~cc_11) & ((cc_10 & bernoulli_boolvector_10) | ((~cc_10) & ((cc_9 & bernoulli_boolvector_9) | ((~cc_9) & ((cc_8 & bernoulli_boolvector_8)
                 | ((~cc_8) & ((cc_7 & bernoulli_boolvector_7) | ((~cc_7) & ((cc_6 & bernoulli_boolvector_6) | ((~cc_6) & ((cc_5 & bernoulli_boolvector_5)                     
                 | ((~cc_5) & ((cc_4 & bernoulli_boolvector_4) | ((~cc_4) & ((cc_3 & bernoulli_boolvector_3) | ((~cc_3) & ((cc_2 & bernoulli_boolvector_2)
                  | ((~cc_2) & ((cc_1 & bernoulli_boolvector_1) | ((~cc_1) & ber_eval_reg)))))))))))))))))))))))))));      
         end
      end      
      
    wire [11:0] rndbits_3;  
    Bivium #(12)
    unrolled_bvium_3(clk, rst, en, 80'h1ad6afbf26b63ce1b266, 80'h530bd8068af338213635, rndbits_3);       
    wire [15:0] cc_prec_57, cc_prec_58, cc_prec_59;
    wire [15:0] pr_rndbits_prec_57, pr_rndbits_prec_58;

    wire [15:0] rndbits_subpart_prec_57, rndbits_subpart_prec_58, rndbits_subpart_prec_59;
    always@*
    begin
        rndbits_buffer_1_next = rndbits_buffer_1;
        rndbits_buffer_2_next = rndbits_buffer_2;
        rndbits_buffer_3_next = rndbits_buffer_3;
        case(i_reg)
            2'b00:
                rndbits_buffer_1_next = rndbits_3;
            2'b01:
                rndbits_buffer_2_next = rndbits_3;
            2'b10:
                rndbits_buffer_3_next = rndbits_3;    
        endcase
    end    
    wire [15:0] bernoulli_boolvector_prec_57, bernoulli_boolvector_prec_58, bernoulli_boolvector_prec_59;
    
    assign bernoulli_boolvector_prec_57 = 16'b0010000010110101; 
    assign bernoulli_boolvector_prec_58 = 16'b1011111101101010;
    assign bernoulli_boolvector_prec_59 = 16'b0111100000001110;
    
    assign rndbits_subpart_prec_57 = {rndbits_buffer_1, rndbits_buffer_2[3:0]};
    assign rndbits_subpart_prec_58 = {rndbits_buffer_2[11:4], rndbits_buffer_3[7:0]};
    assign rndbits_subpart_prec_59 = {rndbits_buffer_3[11:8], rndbits_3};

    assign pr_rndbits_prec_57 = pr_rndbits_intermediate_14 & rndbits_subpart_prec_57;
    assign pr_rndbits_prec_58 = pr_rndbits_prec_58 & rndbits_subpart_prec_58;
    
     assign cc_prec_57 = pr_rndbits_intermediate_14 & ~rndbits_subpart_prec_57;
     assign cc_prec_58 = pr_rndbits_prec_57 & ~rndbits_subpart_prec_58;     
     assign cc_prec_59 = pr_rndbits_prec_58 & ~rndbits_subpart_prec_59;     

    wire [15:0] ber_eval_prec_59;
     assign ber_eval_prec_59 = 
                (cc_prec_59 & bernoulli_boolvector_prec_59) | ((~cc_prec_59) & ((cc_prec_58 & bernoulli_boolvector_prec_58)
                  | ((~cc_prec_58) & ((cc_prec_57 & bernoulli_boolvector_prec_57) | ((~cc_prec_57) & ber_eval_reg)))));
          
    assign ber_frac_accept = j_frac_part == (j_frac_part & ber_eval_reg);
endmodule