`timescale 1ns / 1ps

module subsampler_FSM(input wire clk, rst, input wire fifo_full, output reg state_reg);     
    localparam generate_en = 1'b1, idle = 1'b0;
    reg state_next;
    always@(posedge clk)
    begin
        if(rst) 
        begin
            state_reg <= generate_en;
        end
        else
        begin
            state_reg <= state_next;
        end
    end
    
    always@*
    begin
    state_next = state_reg;   
    case(state_reg)
        generate_en:
            if(fifo_full)
                state_next = idle;
        idle:
            if(!fifo_full)
                state_next = generate_en;
    endcase
    end
endmodule