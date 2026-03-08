

module transcoder_segments(
     input  logic [3:0] addr,     
    output logic [7:0] data
    );
    always_comb begin
        case (addr)
            
            4'd0, 4'd1, 4'd2, 4'd3: data = 8'b11111110; 
            
            
            4'd4: data= 8'b11111101; 
            4'd5: data = 8'b11111011; 
            
            4'd6, 4'd7, 4'd8, 4'd9:data = 8'b11110111;
            
          
            4'd10: data = 8'b11101111; 
            4'd11: data = 8'b11011111; 
            
            default: data= 8'b11111111;
        endcase
    end
    
endmodule
