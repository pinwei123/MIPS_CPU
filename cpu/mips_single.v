//	Title: MIPS Single-Cycle Processor
//	Editor: Selene (Computer System and Architecture Lab, ICE, CYCU)
module mips_single( clk, rst );
	input clk, rst;
	
	// instruction bus
	wire[31:0] instr;
	
	// break out important fields from instruction
	wire [5:0] opcode, funct;
    wire [4:0] rs, rt, rd, shamt;
    wire [15:0] immed;
    wire [31:0] extend_immed, b_offset;
    wire [25:0] jumpoffset;
	
	// datapath signals
    wire [4:0] rfile_wn;
    wire [31:0] rfile_rd1, rfile_rd2, rfile_wd, alu_b, alu_out, b_tgt, pc_next,
                pc, pc_incr, dmem_rdata, jump_addr, branch_addr;

	// control signals
    wire RegWrite, Branch, PCSrc, RegDst, MemtoReg, MemRead, MemWrite, ALUSrc, Zero, Jump, out_Zero;
    wire [1:0] ALUOp;
    wire [2:0] Operation;
    wire dividerReset;

    wire [31:0] ID_pc_incr, ID_instr ;

    wire [5:0] EX_funct, EX_opcode;
    wire [4:0] EX_rt, EX_rd, EX_shamt;
    wire EX_RegDst, EX_ALUSrc, EX_Branch, EX_MemRead, EX_MemWrite, EX_RegWrite, EX_MemtoReg, EX_Jump;
    wire [31:0] EX_rfile_rd1, EX_rfile_rd2, EX_pc_incr, EX_extend_immed, EX_jump_addr;
    wire [1:0] EX_ALUOp;
    
    wire MEM_Zero, MEM_Branch, MEM_MemRead, MEM_MemWrite, MEM_RegWrite, MEM_MemtoReg, MEM_Jump;
    wire [31:0] MEM_alu_out, MEM_rfile_rd1, MEM_rfile_rd2, MEM_b_tgt, MEM_jump_addr;
    wire [4:0] MEM_rfile_wn;

    wire WB_RegWrite, WB_MemtoReg;
    wire [31:0] WB_dmem_rdata, WB_alu_out;
    wire [4:0] WB_rfile_wn;




    
	
    assign opcode = ID_instr[31:26];
    assign rs = ID_instr[25:21];
    assign rt = ID_instr[20:16];
    assign rd = ID_instr[15:11];
    assign shamt = ID_instr[10:6];
    assign funct = ID_instr[5:0];
    assign immed = ID_instr[15:0];
	
	
	// jump offset shifter & concatenation
    assign jumpoffset = ID_instr[25:0];
	assign jump_addr = { ID_pc_incr[31:28], jumpoffset << 2 };

	// module instantiations
	// IF
	reg32 PC( .clk(clk), .rst(rst), .en_reg(1'b1), .d_in(pc_next), .d_out(pc) );

    add32 PCADD( .a(pc), .b(32'd4), .result(pc_incr) );

    memory InstrMem( .clk(clk), .MemRead(1'b1), .MemWrite(1'b0), .wd(32'd0), .addr(pc), .rd(instr) );

    IFID IFID( .clk(clk), .reset(rst), .en_reg(1'b1), .in1(pc_incr), .in2(instr), .out1(ID_pc_incr), .out2(ID_instr) );

    mux2 #(32) JMUX( .sel(MEM_Jump), .a(branch_addr), .b(MEM_jump_addr), .y(pc_next) );

    mux2 #(32) PCMUX( .sel(PCSrc), .a(pc_incr), .b(MEM_b_tgt), .y(branch_addr) );
    
    // ID
    // sign-extender
	sign_extend SignExt( .immed_in(immed), .ext_immed_out(extend_immed) );

    control_single control_single( .opcode(opcode), .RegDst(RegDst), .ALUSrc(ALuSrc), .MemtoReg(MemtoReg), .RegWrite(RegWrite), 
					   .MemRead(MemRead), .MemWrite(MemWrite), .Branch(Branch), .Jump(Jump), .ALUOp(ALUOp));
	

	reg_file RegFile( .clk(clk), .RegWrite(WB_RegWrite), .RN1(rs), .RN2(rt), .WN(WB_rfile_wn), 
					  .WD(rfile_wd), .RD1(rfile_rd1), .RD2(rfile_rd2) );

    IDEX IDEX( .rst(rst), .clk(clk), .RegDst(RegDst), .ALUSrc(ALUSrc), .MemWrite(MemWrite), .MemRead(MemRead), .MemtoReg(MemtoReg), .RegWrite(RegWrite), .ALUop(ALUOp), .RD1(rfile_rd1), .RD2(rfile_rd2), .extend_immed(extend_immed), .rt(rt), .rd(rd), .funct(funct), .shamt(shamt), .jump_addr(jump_addr), .en_reg(1'b1), .branch(Branch), .jump(Jump), .opcode(opcode),
               .out_RegDst(EX_RegDst), .out_ALUSrc(EX_ALUSrc), .out_MemWrite(EX_MemWrite), .out_MemRead(EX_MemRead), .out_MemtoReg(EX_MemtoReg), .out_RegWrite(EX_RegWrite), .out_ALUop(EX_ALUOp), .out_RD1(EX_rfile_rd1), .out_RD2(EX_rfile_rd2), .out_extend_immed(EX_extend_immed), .out_rt(EX_rt), .out_rd(EX_rd), .out_funct(EX_funct), .out_shamt(EX_shamt), .out_jump_addr(EX_jump_addr), .out_branch(EX_Branch), .out_jump(EX_Jump), .out_opcode(EX_opcode) ) ;

    // EX
    // branch offset shifter
    assign b_offset = EX_extend_immed << 2;

    ALU_32bit ALU( .clk(clk), .alu_op(Operation), .dataA(EX_rfile_rd1), .dataB(alu_b), .shamt(EX_shamt), .dataOut(alu_out), .Zero(Zero), .reset(dividerReset) );
	ALUControl ALUControl( .ALUOp(EX_ALUOp), .Signal(EX_funct), .ALUOperation(Operation), .divReset(dividerReset) );
    add32 BRADD( .a(EX_pc_incr), .b(b_offset), .result(b_tgt) );
    mux2 #(32) ALUMUX( .sel(EX_ALUSrc), .a(EX_rfile_rd2), .b(EX_extend_immed), .y(alu_b) );
    mux2 #(5) RFMUX( .sel(EX_RegDst), .a(EX_rt), .b(EX_rd), .y(rfile_wn) );

    BEQBNE BEQBNE( EX_opcode, Zero, out_Zero );

    EXMEM EXMEM( .clk(clk), .reset(rst), .en_reg(1'b1), .data_cin1(EX_Branch), .data_cin2(EX_MemRead), .data_cin3(EX_MemWrite), .data_cin4(EX_RegWrite), .data_cin5(EX_MemtoReg), .data_cin6(EX_Jump),
                 .data_in1(b_tgt), .data_in2(out_Zero), .data_in3(alu_out), .data_in4(EX_rfile_rd2), .data_in5(rfile_wn), .data_in6(EX_rfile_rd1), .data_in7(EX_jump_addr),
                 .data_cout1(MEM_Branch), .data_cout2(MEM_MemRead), .data_cout3(MEM_MemWrite), .data_cout4(MEM_RegWrite), .data_cout5(EX_MemtoReg), .data_cout6(MEM_Jump), 
                 .data_out1(MEM_b_tgt), .data_out2(MEM_Zero), .data_out3(MEM_alu_out), .data_out4(MEM_rfile_rd2), .data_out5(MEM_rfile_wn), .data_out6(MEM_rfile_rd1), .data_out7(MEM_jump_addr) );

    // MEM
    and BR_AND( PCSrc, MEM_Branch, MEM_Zero );
    memory DatMem( .clk(clk), .MemRead(MEM_MemRead), .MemWrite(MEM_MemWrite), .wd(MEM_rfile_rd2), 
				   .addr(MEM_alu_out), .rd(dmem_rdata) );

    MEMWB MEMWB( .rst(rst), .clk(clk), .alu_out2MEM(MEM_alu_out), .dmem_rdata(dmem_rdata), .en_reg(1'b1), .RegWriteMEM(MEM_RegWrite), .MemtoRegMEM(MEM_MemtoReg), .rfile_wn2MEM(MEM_rfile_wn), .RegWriteWB(WB_RegWrite), .MemtoRegWB(WB_MemtoReg), .dmem_rdataWB(WB_dmem_rdata), .alu_out2WB(WB_alu_out), .rfile_wn2WB(WB_rfile_wn) ) ;

    // WB
    mux2 #(32) WRMUX( .sel(WB_MemtoReg), .a(WB_alu_out), .b(WB_dmem_rdata), .y(rfile_wd) );
	   
				   
endmodule
