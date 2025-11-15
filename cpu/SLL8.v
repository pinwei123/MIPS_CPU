module SLL8( sel, din, dout ) ;

 input sel ;
 input[31:0] din ;
 output[31:0] dout ;
 
 wire[31:0] temp , out ;
 
 SLL4 sll0( .sel(sel), .din(din),  .dout(temp) ) ;
 SLL4 sll1( .sel(sel), .din(temp),  .dout(out) ) ;

 assign dout = out ;
 
endmodule