`timescale 1ns / 1ps

module ber_frac_eval(input wire clk, input wire rst, input wire en,
 input wire [64:0] j_frac_part, output reg ber_eval_done_tick, output wire ber_frac_accept);
    localparam ITERATION_NUM_MINUS_1 = 7;
    reg [2:0] i_reg, i_next;
    reg [64:0] pr_rndbits_reg, pr_rndbits_next;
    reg [64:0] ber_eval_reg, ber_eval_next;
    wire [64:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4, pr_rndbits_intermediate_5, 
                pr_rndbits_intermediate_6, pr_rndbits_intermediate_7, pr_rndbits_intermediate_8, pr_rndbits_intermediate_9, pr_rndbits_intermediate_10;
    wire [64:0] rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5, rndbits_subpart_6, rndbits_subpart_7, rndbits_subpart_8,
                rndbits_subpart_9,rndbits_subpart_10;
    wire [64:0] cc_1, cc_2, cc_3, cc_4, cc_5, cc_6, cc_7, cc_8, cc_9, cc_10;
    wire [64:0] bernoulli_boolvector_1, bernoulli_boolvector_2, bernoulli_boolvector_3, bernoulli_boolvector_4,
		bernoulli_boolvector_5, bernoulli_boolvector_6, bernoulli_boolvector_7, bernoulli_boolvector_8,
     bernoulli_boolvector_9, bernoulli_boolvector_10;

    Trivium #(65)
    unrolled_trivium_1(clk, rst, en, 80'h9320b3a78fa5807148ba, 80'h6fe5e0fc2988ed962d5c, rndbits_subpart_1);   
    Trivium #(65)
    unrolled_trivium_2(clk, rst, en, 80'hb3514a3c753890ec9801, 80'hc29dc3c160abeedfaf3c, rndbits_subpart_2);   
    Trivium #(65)
    unrolled_trivium_3(clk, rst, en, 80'h89641c2bd0d01d733831, 80'h4d88bffdbcb17d6b2015, rndbits_subpart_3);   
    Trivium #(65)
    unrolled_trivium_4(clk, rst, en, 80'ha4bb90e0b7afd0899905, 80'h338eeb47d56e737d757c, rndbits_subpart_4);       
 
    Trivium #(65)
    unrolled_trivium_5(clk, rst, en, 80'h6669705d647bf725f9bd, 80'hc9b51b073711eaf1bcd, rndbits_subpart_5);   
    Trivium #(65)
    unrolled_trivium_6(clk, rst, en, 80'h347eb732c7b422acd76f, 80'hf78d5f8a934217745783, rndbits_subpart_6);   
    Trivium #(65)
    unrolled_trivium_7(clk, rst, en, 80'hf875ed2fc784559cdf65, 80'h5d58349be6349fc177d0, rndbits_subpart_7);   
    Trivium #(65)
    unrolled_trivium_8(clk, rst, en, 80'hd6918a53fbf36731ba29, 80'h14152b2cdeec78177dee, rndbits_subpart_8);   
    Trivium #(65)
    unrolled_trivium_9(clk, rst, en, 80'hc3ab7c6c768047b629af, 80'h14152b2cdeec78177dee, rndbits_subpart_9);   
    Trivium #(65)
    unrolled_trivium_10(clk, rst, en, 80'he5cca7f76ad6d3eb0357, 80'hbdac19e049fab60cdf12, rndbits_subpart_10);          

    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            pr_rndbits_reg <=  65'b11111111111111111111111111111111111111111111111111111111111111111;     
            i_reg <= 0;
            ber_eval_reg <= 0;                
        end
        else 
        begin
            if(en)
            begin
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
             
     always@*
     begin
        if(i_reg == ITERATION_NUM_MINUS_1)
        begin
            ber_eval_done_tick = 1'b1;
            i_next = 0;
            pr_rndbits_next =  65'b11111111111111111111111111111111111111111111111111111111111111111;
            ber_eval_next = 0;               
        end     
        else 
        begin
            ber_eval_done_tick = 1'b0;
            i_next = i_reg + 1;  
            pr_rndbits_next = pr_rndbits_intermediate_10;           
            ber_eval_next = 
                (cc_10 & bernoulli_boolvector_10) | ((~cc_10) & ((cc_9 & bernoulli_boolvector_9) | ((~cc_9) & ((cc_8 & bernoulli_boolvector_8)
                 | ((~cc_8) & ((cc_7 & bernoulli_boolvector_7) | ((~cc_7) & ((cc_6 & bernoulli_boolvector_6) | ((~cc_6) & ((cc_5 & bernoulli_boolvector_5)                     
                 | ((~cc_5) & ((cc_4 & bernoulli_boolvector_4) | ((~cc_4) & ((cc_3 & bernoulli_boolvector_3) | ((~cc_3) & ((cc_2 & bernoulli_boolvector_2)
                  | ((~cc_2) & ((cc_1 & bernoulli_boolvector_1) | ((~cc_1) & ber_eval_reg)))))))))))))))))));       
         end
      end      

    wire [64:0] cc;
    wire [64:0] final_bernoulli_boolvector;
    wire [64:0] boolvector_for_evaluation;

    wire [64:0] rnd_65bits;
    Trivium #(65)
    unrolled_bivium_65bits(clk, rst, ber_eval_done_tick, 80'h6a5edf60b86904bda5df, 80'ha4db083cc0a98da0a8c1,  rnd_65bits);    
    assign final_bernoulli_boolvector = 65'b01101110011100100010000110110011100100110001000100000000000000000;
    
    assign cc = pr_rndbits_reg & ~rnd_65bits;
    assign boolvector_for_evaluation = (cc & final_bernoulli_boolvector) | ((~cc) & ber_eval_reg);
    assign ber_frac_accept = j_frac_part == (j_frac_part & boolvector_for_evaluation);
endmodule
