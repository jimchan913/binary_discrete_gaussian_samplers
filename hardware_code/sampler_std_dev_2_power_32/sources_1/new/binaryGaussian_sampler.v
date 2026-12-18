`timescale 1ns / 1ps

module binaryGaussian_sampler(input wire clk, input wire rst, input wire en, output wire [4:0] sample_x);

    wire [64:0] rndbits;
    Trivium #(65) random_number_generator_for_binary_gaussian(clk, rst, en, 80'b11010110000101011000101110111110111111111111100101011101101011011000010010100000,
    80'b11101111100000000101110001010000100011110101100111111010111001111100011110000000, rndbits);
    
    wire [9:0] pipelined_input_data_1; wire [9:0] pipelined_input_data_2; wire [9:0] pipelined_input_data_3; wire [9:0] pipelined_input_data_4;
    wire [9:0] pipelined_input_data_5; wire [9:0] pipelined_input_data_6; wire [9:0] pipelined_input_data_7; wire [9:0] pipelined_input_data_8;
    
    wire [9:0] pipelined_output_data_1; wire [9:0] pipelined_output_data_2; wire [9:0] pipelined_output_data_3; wire [9:0] pipelined_output_data_4;
    wire [9:0] pipelined_output_data_5; wire [9:0] pipelined_output_data_6; wire [9:0] pipelined_output_data_7; wire [9:0] pipelined_output_data_8;    
    // stage 1    
    binary_Gaussian_stage_1 stage_1(rndbits[7:0],pipelined_input_data_1);
    pipelined_register reg_1(clk,rst,en, pipelined_input_data_1, pipelined_output_data_1);
     
    // stage 2 
    binary_Gaussian_stage_2 stage_2(rndbits[15:8], pipelined_output_data_1, pipelined_input_data_2);
    pipelined_register reg_2(clk,rst,en, pipelined_input_data_2, pipelined_output_data_2);
    
    // stage 3
    binary_Gaussian_stage_3 stage_3( rndbits[23:16], pipelined_output_data_2, pipelined_input_data_3);
    pipelined_register reg_3(clk,rst,en, pipelined_input_data_3, pipelined_output_data_3);
    
    //stage 4 
    binary_Gaussian_stage_4 stage_4(rndbits[31:24], pipelined_output_data_3, pipelined_input_data_4);
    pipelined_register reg_4(clk,rst,en, pipelined_input_data_4, pipelined_output_data_4);            
    
    // stage 5
    binary_Gaussian_stage_5 stage_5(rndbits[39:32],pipelined_output_data_4, pipelined_input_data_5);
    pipelined_register reg_5(clk,rst,en, pipelined_input_data_5, pipelined_output_data_5);
     
    // stage 6 
    binary_Gaussian_stage_6 stage_6(rndbits[47:40], pipelined_output_data_5, pipelined_input_data_6);
    pipelined_register reg_6(clk,rst,en, pipelined_input_data_6, pipelined_output_data_6);
    
    // stage 7
    binary_Gaussian_stage_7 stage_7( rndbits[55:48], pipelined_output_data_6, pipelined_input_data_7);
    pipelined_register reg_7(clk,rst,en, pipelined_input_data_7, pipelined_output_data_7);
    
    //stage 8
    binary_Gaussian_stage_8 stage_8(rndbits[63:56], pipelined_output_data_7, pipelined_input_data_8);
    pipelined_register final_reg(clk,rst,en, pipelined_input_data_8, pipelined_output_data_8);            
    
    
    wire [4:0] binary_gaussian_result_prec_64, pr_rndbits_prec_64;
    
    wire [4:0] pr_rndbits_prec_65, cc_prec_65, rndbits_prec_65;
    
    assign binary_gaussian_result_prec_64 = pipelined_output_data_8[9:5];
    assign pr_rndbits_prec_64 = pipelined_output_data_8[4:0];
    
    assign cc_prec_65 = pr_rndbits_prec_64 & ~rndbits_prec_65;    
    assign pr_rndbits_prec_65 = pr_rndbits_prec_64 & rndbits_prec_65;  
    extend_to_5bits mux(rndbits[64], rndbits_prec_65);
   
    assign sample_x = (cc_prec_65 & 5'b11000) | ((~cc_prec_65) & binary_gaussian_result_prec_64);
endmodule
