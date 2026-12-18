`timescale 1ns / 1ps

module ber_frac_eval(input wire clk, input wire rst, input wire en,input wire [92:0] j_frac_part, output reg ber_eval_done_tick, output wire ber_frac_accept);
    localparam ITERATION_NUM_MINUS_1 = 15;
    wire [3:0] search_address;
    reg [3:0] i_reg;
    reg [3:0] i_next;
    reg init_state_reg, init_state_next;
    reg [92:0] pr_rndbits_reg, pr_rndbits_next;
    reg [92:0] ber_eval_reg;
    reg [92:0]  ber_eval_next;
    wire [92:0] pr_rndbits_intermediate_1, pr_rndbits_intermediate_2, pr_rndbits_intermediate_3, pr_rndbits_intermediate_4, pr_rndbits_intermediate_5;
    wire [92:0]  rndbits_subpart_1,rndbits_subpart_2,rndbits_subpart_3, rndbits_subpart_4,
                rndbits_subpart_5;
                
    wire [92:0] cc_1, cc_2, cc_3, cc_4, cc_5;
    wire [92:0] bernoulli_boolvector_1, bernoulli_boolvector_2, bernoulli_boolvector_3, bernoulli_boolvector_4,
		bernoulli_boolvector_5;
      wire [11:0] rndbits_12bits;
       reg [8:0]rndbits_buffer_1;
       reg [11:0] rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5,
       rndbits_buffer_6, rndbits_buffer_7, rndbits_buffer_8, rndbits_buffer_9, rndbits_buffer_10, rndbits_buffer_11,
       rndbits_buffer_12, rndbits_buffer_13, rndbits_buffer_14, rndbits_buffer_15;   
      reg [8:0] rndbits_buffer_1_next;
      reg [11:0]  rndbits_buffer_2_next, rndbits_buffer_3_next, rndbits_buffer_4_next, rndbits_buffer_5_next,
       rndbits_buffer_6_next, rndbits_buffer_7_next, rndbits_buffer_8_next, rndbits_buffer_9_next, rndbits_buffer_10_next, rndbits_buffer_11_next,
       rndbits_buffer_12_next, rndbits_buffer_13_next, rndbits_buffer_14_next, rndbits_buffer_15_next;   
         
          
    Trivium #(93)
    unrolled_trivium_1(clk, rst, en, 80'h9320b3a78fa5807148ba, 80'h6fe5e0fc2988ed962d5c, rndbits_subpart_1);   
    Trivium #(93)
    unrolled_trivium_2(clk, rst, en, 80'hb3514a3c753890ec9801, 80'hc29dc3c160abeedfaf3c, rndbits_subpart_2);   
    Trivium #(93)
    unrolled_trivium_3(clk, rst, en, 80'h89641c2bd0d01d733831, 80'h4d88bffdbcb17d6b2015, rndbits_subpart_3);   
    Trivium #(93)
    unrolled_trivium_4(clk, rst, en, 80'ha4bb90e0b7afd0899905, 80'h338eeb47d56e737d757c, rndbits_subpart_4);       
    Trivium #(93)
    unrolled_trivium_5(clk, rst, en, 80'h6669705d647bf725f9bd, 80'hc9b51b073711eaf1bcd, rndbits_subpart_5);   

   
    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            init_state_reg <= 1'b0;
            pr_rndbits_reg <=  93'b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111;          
            i_reg <= 0;
            ber_eval_reg <= 0;
        end
        else 
        begin
            if(en)
            begin
                init_state_reg <= init_state_next;
                i_reg <= i_next;
                pr_rndbits_reg <= pr_rndbits_next;
                ber_eval_reg <= ber_eval_next;
            end
        end
    end
   
    assign search_address = (init_state_reg || en) ? i_next : i_reg; 
   
    always@*
    begin
        init_state_next = init_state_reg;
        case(init_state_reg)
            1'b0:
                if(en)
                    init_state_next = 1'b1;
        endcase
    end
    
    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            rndbits_buffer_1 <= 0;
            rndbits_buffer_2 <= 0;  
            rndbits_buffer_3 <= 0;     
            rndbits_buffer_4 <= 0;
            rndbits_buffer_5 <= 0;  
            rndbits_buffer_6 <= 0; 
            rndbits_buffer_7 <= 0;     
            rndbits_buffer_8 <= 0;
            rndbits_buffer_9 <= 0;  
            rndbits_buffer_10 <= 0; 
            rndbits_buffer_11 <= 0; 
            rndbits_buffer_12 <= 0;     
            rndbits_buffer_13 <= 0;
            rndbits_buffer_14 <= 0;  
            rndbits_buffer_15 <= 0; 
                                                                    
        end
        else
        begin
            rndbits_buffer_1 <= rndbits_buffer_1_next;
            rndbits_buffer_2 <= rndbits_buffer_2_next;  
            rndbits_buffer_3 <= rndbits_buffer_3_next;     
            rndbits_buffer_4 <= rndbits_buffer_4_next;
            rndbits_buffer_5 <= rndbits_buffer_5_next;  
            rndbits_buffer_6 <= rndbits_buffer_6_next; 
            rndbits_buffer_7 <= rndbits_buffer_7_next;     
            rndbits_buffer_8 <= rndbits_buffer_8_next;
            rndbits_buffer_9 <= rndbits_buffer_9_next;  
            rndbits_buffer_10 <= rndbits_buffer_10_next;        
            rndbits_buffer_11 <= rndbits_buffer_11_next;     
            rndbits_buffer_12 <= rndbits_buffer_12_next;
            rndbits_buffer_13 <= rndbits_buffer_13_next;  
            rndbits_buffer_14 <= rndbits_buffer_14_next;    
            rndbits_buffer_15 <= rndbits_buffer_15_next;                                                 
        end
    end
    always@*
    begin
        rndbits_buffer_1_next = rndbits_buffer_1;
        rndbits_buffer_2_next = rndbits_buffer_2;      
        rndbits_buffer_3_next = rndbits_buffer_3;
        rndbits_buffer_4_next = rndbits_buffer_4;     
        rndbits_buffer_5_next = rndbits_buffer_5;
        rndbits_buffer_6_next = rndbits_buffer_6;      
        rndbits_buffer_7_next = rndbits_buffer_7;
        rndbits_buffer_8_next = rndbits_buffer_8;  
        rndbits_buffer_9_next = rndbits_buffer_9;
        rndbits_buffer_10_next = rndbits_buffer_10;  
        rndbits_buffer_11_next = rndbits_buffer_11;      
        rndbits_buffer_12_next = rndbits_buffer_12;      
        rndbits_buffer_13_next = rndbits_buffer_13;      
        rndbits_buffer_14_next = rndbits_buffer_14;   
        rndbits_buffer_15_next = rndbits_buffer_15;  
                                                                
        case(i_reg)                        
            4'b0000:begin rndbits_buffer_1_next = rndbits_12bits[8:0]; end
            4'b0001: rndbits_buffer_2_next = rndbits_12bits;
            4'b0010: rndbits_buffer_3_next = rndbits_12bits; 
            4'b0011: rndbits_buffer_4_next = rndbits_12bits;
            4'b0100: rndbits_buffer_5_next = rndbits_12bits;
            4'b0101: rndbits_buffer_6_next = rndbits_12bits; 
            4'b0110: rndbits_buffer_7_next = rndbits_12bits; 
            4'b0111: rndbits_buffer_8_next = rndbits_12bits; 
            4'b1000: rndbits_buffer_9_next = rndbits_12bits;  
            4'b1001: rndbits_buffer_10_next = rndbits_12bits;    
            4'b1010: rndbits_buffer_11_next = rndbits_12bits;   
            4'b1011: rndbits_buffer_12_next = rndbits_12bits; 
            4'b1100: rndbits_buffer_13_next = rndbits_12bits; 
            4'b1101: rndbits_buffer_14_next = rndbits_12bits; 
            4'b1110: rndbits_buffer_15_next = rndbits_12bits;                                                       
        endcase
    end        
     assign pr_rndbits_intermediate_1 = pr_rndbits_reg & rndbits_subpart_1;
     assign pr_rndbits_intermediate_2 = pr_rndbits_intermediate_1 & rndbits_subpart_2;   
     assign pr_rndbits_intermediate_3 = pr_rndbits_intermediate_2 & rndbits_subpart_3;
     assign pr_rndbits_intermediate_4 = pr_rndbits_intermediate_3 & rndbits_subpart_4;    
     assign pr_rndbits_intermediate_5 = pr_rndbits_intermediate_4 & rndbits_subpart_5;         
     assign cc_1 = pr_rndbits_reg & ~rndbits_subpart_1;
     assign cc_2 = pr_rndbits_intermediate_1 & ~rndbits_subpart_2;  
     assign cc_3 = pr_rndbits_intermediate_2 & ~rndbits_subpart_3;
     assign cc_4 = pr_rndbits_intermediate_3 & ~rndbits_subpart_4;    
     assign cc_5 = pr_rndbits_intermediate_4 & ~rndbits_subpart_5;       
    /*
    ber_vec_table_1 table_1(i_reg, bernoulli_boolvector_1);
    ber_vec_table_2 table_2(i_reg, bernoulli_boolvector_2);
    ber_vec_table_3 table_3(i_reg, bernoulli_boolvector_3);
    ber_vec_table_4 table_4(i_reg, bernoulli_boolvector_4);             
    ber_vec_table_5 table_5(i_reg, bernoulli_boolvector_5);  
               */
    ber_vec_rom_1 table_1(clk, search_address, bernoulli_boolvector_1);
    ber_vec_rom_2 table_2(clk, search_address, bernoulli_boolvector_2);
    ber_vec_rom_3 table_3(clk,  search_address, bernoulli_boolvector_3);
    ber_vec_rom_4 table_4(clk,  search_address, bernoulli_boolvector_4);             
    ber_vec_rom_5 table_5(clk,  search_address, bernoulli_boolvector_5);
                   
     always@*
     begin
        if(i_reg == ITERATION_NUM_MINUS_1)
        begin
            ber_eval_done_tick = 1'b1;
            i_next = 0;
            pr_rndbits_next =  93'b111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111; 
            ber_eval_next = 0;               
        end     
        else 
        begin
            ber_eval_done_tick = 1'b0;
            i_next = i_reg + 1;  
            pr_rndbits_next = pr_rndbits_intermediate_5;           
            ber_eval_next = 
            (cc_5 & bernoulli_boolvector_5)                     
                 | ((~cc_5) & ((cc_4 & bernoulli_boolvector_4) | ((~cc_4) & ((cc_3 & bernoulli_boolvector_3) | ((~cc_3) & ((cc_2 & bernoulli_boolvector_2)
                 | ((~cc_2) & ((cc_1 & bernoulli_boolvector_1) | ((~cc_1) & ber_eval_reg)))))))));       
         end
      end      
      
    wire [92:0] rndbits_for_precision_81, rndbits_for_precision_82;

    wire [92:0] cc_precision_81, cc_precision_82;
    wire [92:0] bernoulli_boolvector_precision_81, bernoulli_boolvector_precision_82;
    wire [92:0] boolvector_for_evaluation;
    wire [92:0] pr_rndbits_precision_81;

    Trivium #(12)
    unrolled_trivium_final(clk, rst, en, 80'hc6aee5decb2fb5966c2d, 80'h381a746bf337640b756d, rndbits_12bits);
    assign rndbits_for_precision_81 = {rndbits_buffer_1, rndbits_buffer_2, rndbits_buffer_3, rndbits_buffer_4, rndbits_buffer_5, rndbits_buffer_6, rndbits_buffer_7, rndbits_buffer_8};
    assign rndbits_for_precision_82 = {rndbits_buffer_9,
        rndbits_buffer_10, rndbits_buffer_11, rndbits_buffer_12, rndbits_buffer_13, rndbits_buffer_14, rndbits_buffer_15, rndbits_12bits[8:0]}; 

    assign bernoulli_boolvector_precision_81 = 93'b000111111001001001101111000101000010010110101011010100110110010010110110001111110111111111111;
    assign bernoulli_boolvector_precision_82 = 93'b011110100000000101010001111111011000011001010101101010011011001001011011000111111011111111111;
    
    assign pr_rndbits_precision_81 = pr_rndbits_reg & rndbits_for_precision_81;
    assign cc_precision_81 = pr_rndbits_reg & ~rndbits_for_precision_81;  
    assign cc_precision_82 = pr_rndbits_precision_81 & ~rndbits_for_precision_82; 
    

         
    assign boolvector_for_evaluation =  (cc_precision_82 & bernoulli_boolvector_precision_82) | ((~cc_precision_82) & ((cc_precision_81 & bernoulli_boolvector_precision_81) | ((~cc_precision_81) & ber_eval_reg)));
    assign ber_frac_accept = j_frac_part == (j_frac_part & boolvector_for_evaluation);
endmodule