
module counter#(parameter WIDTH )(

input logic clock,
    input logic reset_n,
    input logic en,
    output logic [WIDTH-1:0] count  
    );
    always_ff @(posedge clock) begin
    if(reset_n == 0)
        count <= 0;
    else if (en == 1)
        count <= count + 1;  
end
endmodule
