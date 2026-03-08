

module counter_1s(
 input logic clk,
 input logic rst,
 output logic pulse_at_1s
  
    );
logic w1;
logic [31:0] w2;
or p1(w1, rst, pulse_at_1s);

   counter #(.WIDTH(32))dut(

     .clock(clk),
     .reset_n(!w1),
     .en(1'b1),
     .count(w2)
    );
    
    comp_eq c1 (
     .in0(32'd124_999),
     .in1(w2),
     .out( pulse_at_1s)
    );
endmodule
