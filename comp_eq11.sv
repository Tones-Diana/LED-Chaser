


module comp_eq11(
input logic [3:0] in0,
input logic [3:0] in1,
output logic  out
    );
       always_comb
   if (in0 == in1) out = 1'b1;
    else out = 1'b0;
endmodule
