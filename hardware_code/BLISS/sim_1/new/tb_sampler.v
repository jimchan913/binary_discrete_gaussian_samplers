`timescale 1ns / 1ps
module tb_sampler();

    reg clk, rst;
    wire [12:0] sample_z;
    wire z_valid;
    wire ber_eval_done_tick;
    integer FILE1;
  //  wire [2:0] binary_gaussian_fifo_counter;
    bernoulli_sampler sampler(clk, rst, sample_z, z_valid, ber_eval_done_tick/*, binary_gaussian_fifo_counter*/);
    
    reg [31:0] num_z_valid;
    wire [31:0] num_z_valid_next;

    reg [31:0] num_ber_trials;
    wire [31:0] num_ber_trials_next;
    reg [31:0]  num_cycles;
    
     wire [31:0] num_cycles_next;        
    initial 
    begin 
    clk = 0;
    rst = 1;
    FILE1 = $fopen("C:/Users/jimmy/Desktop/Verify_Samples/BLISS_2000_samples.txt", "w");
    #20 rst = 0;
                 
    end
    always 
    begin
        #10 clk = ~clk;
    end
    always@(posedge clk)
    begin
       if(z_valid == 1 && num_z_valid <50000)
      begin
             $fdisplay(FILE1, "%d", sample_z);
      end       
    end
    always@(num_z_valid)
    begin
      if(num_z_valid == 50000)
      begin
         $display("done writing to file");
         $fclose(FILE1);  
      end     
    end
    always @(posedge clk)
    begin
        if(rst)
        begin
            num_z_valid <=0;
            num_ber_trials<= 0;
            num_cycles <= 0;
        end
        else
        begin
            num_z_valid <= num_z_valid_next;
            num_ber_trials <= num_ber_trials_next;
            num_cycles <= num_cycles_next;       
        end
    end
    assign num_z_valid_next = z_valid ?num_z_valid + 1: num_z_valid;
    assign num_ber_trials_next = ber_eval_done_tick ? num_ber_trials + 1 : num_ber_trials;   
    assign num_cycles_next = num_cycles + 1;
    
endmodule
