`timescale 1ns / 1ps

module activate_uniform_sampler_fsm(input wire clk, input wire rst, input wire binary_gaussian_fifo_empty, 
input wire binary_gaussian_fifo_full,
output wire sampler_en);

    localparam idle = 1'b0, generate_en = 1'b1;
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
                if(binary_gaussian_fifo_full)
                begin
                    state_next = generate_en;
                end     
            generate_en:
                if(binary_gaussian_fifo_empty)
                    state_next = idle;
        endcase
    end
    assign sampler_en = state_reg;
endmodule
