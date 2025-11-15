`timescale 1ns/1ns
module ALU_Slice( a, b, cin, Binvert, less, sel, cout, dataOut );

    input a, b ,cin, Binvert, less ;
    input [1:0] sel ;
    output cout, dataOut ;
    wire w1, w2, w3, w4, temp_b ;

    and ( w1, a, b ) ;
    or ( w2, a, b ) ;
    xor ( temp_b, b, Binvert ) ;
    FA FA( .a(a), .b(temp_b), .cin(cin), .cout(cout), .sum(w3) ) ;
  
    assign w4 = less ;

    MUX_ALU MUX_ALU( .dataOut(dataOut), .w1(w1), .w2(w2), .w3(w3), .w4(w4), .sel(sel) ) ;
						
endmodule