

module transcoder_digits(
    input  logic [3:0] addr, 
    output logic [3:0] data      
    );
    always_comb begin
        case (addr)
            4'd0:    data = 4'b0111; 
            4'd2:    data= 4'b1011;
            4'd3:    data = 4'b1101;
            4'd4:    data = 4'b1110;
            
            4'd4, 4'd5: data = 4'b1110; 
            
          
            4'd6: data = 4'b1110; 
            4'd7: data= 4'b1101; 
            4'd8: data = 4'b1011; 
            4'd9: data = 4'b0111; 
            
            
            4'd10, 4'd11: data = 4'b0111;
            
            default: data = 4'b1111; 
            
            
        endcase
        end
    
    
endmodule
