`timescale 1ns / 1ps

module ber_eval_enable_FSM(input wire clk, input wire rst, input wire one_fifo_is_empty, 
input wire binary_gaussian_fifo_full, input wire uniform_fifo_full, 
output wire ber_eval_en);

    localparam idle = 2'b0, generate_en = 2'b1;
    reg  state_reg, state_next;
    always@(posedge clk)
    begin
        if(rst)
        begin
            state_reg <= idle;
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
            idle:
                if(binary_gaussian_fifo_full && uniform_fifo_full)
                begin
                    state_next = generate_en;
                end     
            generate_en:
                if(one_fifo_is_empty)
                    state_next = idle;
        endcase
    end
    assign ber_eval_en = state_reg;
endmodule
