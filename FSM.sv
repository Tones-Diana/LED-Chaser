


module FSM(
input logic clk,
 input logic rst,
 input logic start,
 input logic stop,
 input logic stop_at_end,
 input logic reached_end_of_lap,
 output logic enable_counters,
 output logic reset_counters
    );
localparam STATE_RESET= 2'b00;
localparam STATE_IDLE = 2'b01;
localparam STATE_RUN_FOREVER= 2'b10;
localparam STATE_RUN_UNTIL_END= 2'b11;

logic [1:0] state, state_next;
always_ff @(posedge clk) begin
    if(rst == 1)
        state <= STATE_RESET;
    else
        state <= state_next;
end
always_comb begin
    state_next = state;
    case(state)
        STATE_RESET: begin
                       state_next = STATE_IDLE;  
                     end
         STATE_IDLE : begin
                         if(start == 0) state_next = STATE_IDLE;
                         else  state_next=STATE_RUN_FOREVER;
                     end
        STATE_RUN_FOREVER:begin
         if(stop==1)state_next =STATE_IDLE ;
          else if(stop==0&&stop_at_end==0) state_next=STATE_RUN_FOREVER;
           else if(stop_at_end==1) state_next=STATE_RUN_UNTIL_END;
        end
        STATE_RUN_UNTIL_END:begin
        if(reached_end_of_lap==1)state_next =STATE_IDLE ;
          else state_next=STATE_RUN_UNTIL_END;
          
                           end
                           
         
        default: state_next =  STATE_RESET;
    endcase
end
assign reset_counters  = (state == STATE_RESET);
assign  enable_counters = (state == STATE_RUN_FOREVER)|| (state == STATE_RUN_UNTIL_END);


endmodule
