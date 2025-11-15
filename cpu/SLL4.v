module SLL4( sel, din , dout ) ;

 input sel ;
 input[31:0] din ;
 output[31:0] dout ;
 
 wire[31:0] temp, out ;
 
 SLL2 sll0( .sel(sel), .din(din),  .dout(temp) ) ;
 SLL2 sll1( .sel(sel), .din(temp),  .dout(out) ) ;

 assign dout = out ;
 
endmodule