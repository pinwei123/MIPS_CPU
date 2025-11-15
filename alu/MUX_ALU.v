`timescale 1ns/1ns
module MUX_ALU( dataOut, w1, w2, w3, w4, sel );

    output dataOut ;
    input w1, w2, w3, w4 ;
    input [1:0] sel ;

  
    assign dataOut = ( sel == 2'b00 ) ? w1 :
	                 ( sel == 2'b01 ) ? w2 :
		             ( sel == 2'b10 ) ? w3 :
		             ( sel == 2'b11 ) ? w4 :
				     2'bx ;
						
endmodule