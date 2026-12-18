`timescale 1ns / 1ps

module control_fsm(input wire clk, input wire rst, output reg state_reg);
    localparam ber_eval_init = 1'b1, ber_eval_ready = 1'b0;
    reg [2:0] init_counter; reg [2:0] init_counter_next;
    reg state_next;
    always@(posedge clk, posedge rst)
    begin
        if(rst)
        begin
            state_reg <= ber_eval_init;
            init_counter <= 0;
        end
        else
        begin
            state_reg <= state_next;
            init_counter <= init_counter_next;
        end        
    end
    
    always@*
    begin
        state_next = state_reg;
        init_counter_next = init_counter;
        case(state_reg)
            ber_eval_init:
            begin
               if(init_counter != 3'b100) 
               begin
                 init_counter_next = init_counter + 1;
               end 
               else
               begin
                 state_next = ber_eval_ready;
               end
            end
            ber_eval_ready:
            begin
            end
        endcase    
    end
endmodule
