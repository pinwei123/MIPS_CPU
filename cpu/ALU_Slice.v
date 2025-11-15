`timescale 1ns/1ns
module ALU_Slice( a, b, cin, Binvert, less, sel, cout, dataOut );

    input a, b ,cin, Binvert, less ;
    input [2:0] sel ;
    output cout, dataOut ;
    wire w1, w2, w3, w4, w5, temp_b ;
	wire addout, subout ;

    and ( w1, a, b ) ;
    or ( w2, a, b ) ;
    xor ( temp_b, b, Binvert ) ;
    //FA FA( .a(a), .b(temp_b), .cin(cin), .cout(cout), .sum(w3) ) ;
	FA add( .a(a), .b(temp_b), .cin(cin), .cout(addout), .sum(w3) ) ;
    FA sub( .a(a), .b(temp_b), .cin(cin), .cout(subout), .sum(w5) ) ;
 
    assign w4 = less ;
	assign dataOut=(sel==3'b010)?w3:
               (sel==3'b110)?w5:
               (sel==3'b000)?w1:
               (sel==3'b001)?w2:
			   (sel==3'b111)?w4:
			   1'd0;
			   
	assign cout =(sel == 3'b010)?addout:
				 (sel==3'b110 || sel==3'b111)?subout:1'b0;
	
    
						
endmodule