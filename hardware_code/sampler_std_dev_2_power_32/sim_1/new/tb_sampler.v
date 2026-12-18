`timescale 1ns / 1ps
module tb_sampler();

    reg clk, rst;
    wire [36:0] sample_z;
    wire z_valid;
    wire ber_eval_done_tick;
    wire b;
    wire [15:0] r;
    bernoulli_sampler sampler(clk, rst, sample_z, z_valid, ber_eval_done_tick, b, r);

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
    #20 rst = 0;
    
    @(num_cycles ==  1000000)
        $display("In 10000000 cycles,  number of samples = ",
         num_z_valid);    
    end
    always 
    begin
        #10 clk = ~clk;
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
    assign num_z_valid_next= z_valid ? num_z_valid + 1: num_z_valid;
    assign num_ber_trials_next = ber_eval_done_tick ? num_ber_trials + 1 : num_ber_trials;   
    assign num_cycles_next = num_cycles + 1;
    
endmodule
