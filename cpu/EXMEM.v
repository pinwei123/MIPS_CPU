module EXMEM(clk, reset, en_reg, data_cin1, data_cin2, data_cin3, data_cin4, data_cin5, data_cin6,
			, data_in1, data_in2, data_in3, data_in4, data_in5, data_in6, data_in7,
			, data_cout1, data_cout2, data_cout3, data_cout4, data_cout5, data_cout6, 
			, data_out1, data_out2, data_out3, data_out4, data_out5, data_out6, data_out7);
	input clk,reset,en_reg;
	input data_cin1,data_cin2,data_cin3,data_cin4,data_cin5,data_cin6;
	input[31:0] data_in1,data_in4,data_in3,data_in6, data_in7;
	input[4:0] data_in5;
	input data_in2;

	output data_cout1,data_cout2,data_cout3,data_cout4,data_cout5,data_cout6;
	output[31:0] data_out1,data_out4,data_out3,data_out6, data_out7;
	output[4:0] data_out5;
	output data_out2;

	reg data_cout1,data_cout2,data_cout3,data_cout4,data_cout5,data_cout6;
	reg[31:0] data_out1,data_out4,data_out3,data_out6, data_out7;
	reg[4:0] data_out5;
	reg data_out2;

	always@(posedge clk )begin
		if(reset)begin
			data_out1<=32'd0;
			data_out2<=1'd0;
			data_out3<=32'd0;
			data_out4<=32'd0;
			data_out5<=5'd0;
			data_out6<=32'd0;
			data_out7<=32'd0;
			data_cout1<=1'd0;
			data_cout2<=1'd0;
			data_cout3<=1'd0;
			data_cout4<=1'd0;
			data_cout5<=1'd0;
			data_cout6<=1'd0;

		end
		else if(en_reg) begin
			data_out1<=data_in1;
			data_out2<=data_in2;
			data_out3<=data_in3;
			data_out4<=data_in4;
			data_out5<=data_in5;
			data_out6<=data_in6;
			data_out7<=data_in7;
			data_cout1<=data_cin1;
			data_cout2<=data_cin2;
			data_cout3<=data_cin3;
			data_cout4<=data_cin4;
			data_cout5<=data_cin5;
			data_cout6<=data_cin6;
		end
		
	end

endmodule