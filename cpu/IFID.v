module IFID( clk, reset, en_reg, in1, in2, out1, out2);
    input clk,reset,en_reg;
	input[31:0] in1,in2;
	output[31:0] out1, out2;
	reg[31:0] out1, out2;

	always@( posedge clk ) 
    begin
		if( reset )
        begin
			out1 <= 32'd0;
			out2 <= 32'd0;
		end

		else if ( en_reg ) 
        begin
			out1 <= in1;
			out2 <= in2;
		end
		
	end

endmodule