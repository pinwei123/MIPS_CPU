module IDEX(  rst, clk, RegDst, ALUSrc, MemWrite, MemRead, MemtoReg, RegWrite, ALUop, RD1, RD2, extend_immed, rt, rd, funct, shamt, jump_addr, en_reg, branch, jump, opcode, out_RegDst, out_ALUSrc, out_MemWrite, out_MemRead, out_MemtoReg, out_RegWrite, out_ALUop, out_RD1, out_RD2, out_extend_immed, out_rt, out_rd, out_funct, out_shamt, out_jump_addr, out_branch, out_jump, out_opcode ) ;
  
  input rst, clk, RegDst, ALUSrc, MemtoReg, RegWrite, MemRead, MemWrite, en_reg, branch, jump ;
  input [1:0] ALUop ;
  input [4:0] rt, rd, shamt ;
  input [5:0] funct, opcode ;
  input [31:0] PC, RD1, RD2, extend_immed, jump_addr ;

  output reg out_RegDst, out_ALUSrc, out_MemtoReg, out_RegWrite, out_MemRead, out_MemWrite, out_branch, out_jump ;
  output reg [1:0] out_ALUop ;
  output reg [4:0] out_rt, out_rd, out_shamt ;
  output reg [5:0] out_funct, out_opcode ;
  output reg [31:0] out_RD1, out_RD2, out_extend_immed, out_jump_addr ;
  
  always @ ( posedge clk ) begin
    if ( rst ) begin

    out_RegDst <= 1'b0 ;
    out_ALUSrc <= 1'b0 ;
    out_MemWrite <= 1'b0 ;
    out_MemRead <= 1'b0 ;
    out_MemtoReg <= 1'b0 ;
    out_RegWrite <= 1'b0 ;
    out_ALUop <= 2'b0 ;
    out_RD1 <= 32'b0 ;
    out_RD2 <= 32'b0 ;
    out_extend_immed <= 32'b0 ;
    out_rt <= 5'b0 ;
    out_rd <= 5'b0 ;
    out_funct <= 6'b0 ;
    out_shamt <= 5'b0 ;
	  out_branch <= 1'b0 ;
  	out_jump <= 1'b0 ;
    out_opcode <= 6'b0;
    out_jump_addr <= 32'b0;
	

    end

    else if ( en_reg )  begin

    out_RegDst <= RegDst ;
    out_ALUSrc <= ALUSrc ;
    out_MemWrite <= MemWrite ;
    out_MemRead <= MemRead ;
    out_MemtoReg <= MemtoReg ;
    out_RegWrite <= RegWrite ;
    out_ALUop <= ALUop ;
    out_RD1 <= RD1 ;
    out_RD2 <= RD2 ;
    out_extend_immed <= extend_immed ;
    out_rt <= rt ;
    out_rd <= rd ;
    out_funct <= funct ;
    out_shamt <= shamt ;
    out_branch <= branch ;
 	  out_jump <= jump ;
    out_opcode <= opcode;
    out_jump_addr <= jump_addr;

    end
    
  end
  
endmodule