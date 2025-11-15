`timescale 1ns/1ns
module FA( a, b, cin, cout, sum );
    input a, b, cin;
    output cout, sum;
    wire w1, w2, w3, w4;

    xor( w1, a, b );
    xor( sum, w1, cin );

    or( w2, a, b );
    and( w3, w2, cin );
    and( w4, a, b );
    or( cout, w3, w4 );
    
endmodule
