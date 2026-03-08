

module TOP(
 input logic clk,
 input logic rst,
 input logic start,
 input logic stop,
 input logic stop_at_end,
 output logic [7:0] nr_laps,
 output logic [3:0] digits,
 output logic [7:0] segments
    );
    logic [3:0] Y;
    logic w1,w3,w2,w4,w5,r,b,g;
    and p1(g, w1, w3);
    and p2(w5, b, g);
    and p3(w4, b, w3);
    or p4(w2, g , r);
   counter_1s cnt(
 .clk(clk),
 .rst(r),
 .pulse_at_1s(w3)
    );  
    comp_eq11 comp(
    .in0(4'd11),
    .in1(Y),
    .out(w1)
        );
        
    FSM fsm( 
 .clk(clk),
 .rst(rst) ,
 .start(start),
 .stop(stop),
 .stop_at_end(stop_at_end) ,
 .reached_end_of_lap(g) ,
   . enable_counters(b),
   . reset_counters(r)
       ); 
     counter #(.WIDTH(8))cnt1(

     .clock(clk),
     .reset_n(!r),
     .en(w5),
     .count(nr_laps)
    );
    
      counter #(.WIDTH(4))cnt2(

     .clock(clk),
     .reset_n(!w2),
     .en(w4),
     .count(Y)
    );
   transcoder_segments ts(
.addr(Y) ,
.data(segments)
    );
    
transcoder_digits td(
   .addr(Y),
   .data(digits)  
    );
 
    
endmodule
