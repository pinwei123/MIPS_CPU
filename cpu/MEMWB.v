module MEMWB( rst, clk, alu_out2MEM, dmem_rdata, en_reg, RegWriteMEM, MemtoRegMEM, rfile_wn2MEM, RegWriteWB, MemtoRegWB, dmem_rdataWB, alu_out2WB, rfile_wn2WB ) ;
	input clk,rst,en_reg;
	input RegWriteMEM,MemtoRegMEM;
	input[31:0] dmem_rdata,alu_out2MEM;
	input[4:0]rfile_wn2MEM;

	output RegWriteWB,MemtoRegWB;
	output[31:0]dmem_rdataWB,alu_out2WB;
	output[4:0]rfile_wn2WB;

	reg RegWriteWB,MemtoRegWB;
	reg[31:0]dmem_rdataWB,alu_out2WB;
	reg[4:0]rfile_wn2WB;
	

	always@(posedge clk)begin
		if(rst)
  		begin
			dmem_rdataWB <= 32'd0;
			alu_out2WB <= 32'd0;
			rfile_wn2WB <= 5'd0;
			RegWriteWB <= 1'd0;
			MemtoRegWB <= 1'd0;
		end
		else if(en_reg) 
		begin
			dmem_rdataWB <= dmem_rdata;
			alu_out2WB <= MemtoRegMEM;
			rfile_wn2WB <= rfile_wn2MEM;
			RegWriteWB <= RegWriteMEM;
			MemtoRegWB <= MemtoRegMEM;
		end
		
	end

endmodule
