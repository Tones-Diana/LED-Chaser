

`timescale 1ns / 1ps
module top_tb();
 logic clk;
 logic rst;
 logic start;
 logic stop;
 logic stop_at_end;
 logic [7:0] nr_laps;
 logic [3:0] digits;
 logic [7:0] segments;
 
 initial begin
  clk = 0;
    forever #4 clk= ~clk;
    
 end
 initial begin
        rst = 0;
        start = 0;
        stop = 0;
        stop_at_end = 0;
        
      // 2. Pornire
    #10 start = 1;
    #20 start = 0; // Luăm degetul de pe start
    
    // 3. Lăsăm să ruleze puțin (să vedem LED-ul învârtindu-se)
    // Dacă ai pus limita de 149_999, pune un timp mai mare aici:
    #1000000; 

    // 4. Testăm oprirea elegantă (la final de tură)
    stop_at_end = 1;
    
    // 5. Așteptăm să vedem cumReached_end_of_lap îl oprește automat
    
    #15000000;
    $display("Test finalizat!");
    $stop();
 end
 
 TOP DUT  (
 .*
    );
endmodule
