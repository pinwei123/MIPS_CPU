
module FA( a, b, cin, cout, sum );
    input a, b, cin;
    output cout, sum;
    wire w1, w2, w3, w4, w5;

	and(w1, a, b);
	and(w2, a, cin) ;
	and(w3, b, cin) ;
	or(w4, w1, w2) ;
	or(cout, w3, w4) ;
	xor(w5, a, b) ;
	xor(sum, w5, cin) ;
	
endmodule
