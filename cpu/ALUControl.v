`timescale 1ns/1ns
module ALUControl( ALUOp, Signal, ALUOperation,divReset );
input [1:0] ALUOp ;
input [5:0] Signal ;
output [2:0] ALUOperation ;
output reg divReset;


//   Signal ( 6-bits)?
//   AND  : 36
//   OR   : 37
//   ADD  : 32
//   SUB  : 34
//   SRL  : 2
//   SLT  : 42
//   DIVU : 27

reg [2:0] ALUOperation;
reg [5:0] temp ;
reg [6:0] counter ;


parameter F_AND = 6'b100100;
parameter F_OR  = 6'b100101;
parameter F_ADD = 6'b100000;
parameter F_SUB = 6'b100010;
parameter F_SLT = 6'b101010;
parameter F_SLL = 6'b000000;
parameter F_DIVU= 6'b011011;
parameter F_MFHI= 6'b010000;
parameter F_MFLO= 6'b010010;

//�w�q�U�ذT��


parameter ALU_add = 3'b010;
parameter ALU_sub = 3'b110;
parameter ALU_and = 3'b000;
parameter ALU_or  = 3'b001;
parameter ALU_slt = 3'b111;
parameter ALU_sll = 3'b011;
parameter ALU_mfhi = 3'b100;
parameter ALU_mflo = 3'b101;



always @(ALUOp or Signal)
begin
    case (ALUOp) 
        2'b00 : ALUOperation = ALU_add;
        2'b01 : ALUOperation = ALU_sub;
	    2'b11 : ALUOperation = ALU_or;
        2'b10 : case (Signal) 
            F_AND : ALUOperation = ALU_add;
            F_SUB : ALUOperation = ALU_sub;
            F_AND : ALUOperation = ALU_and;
            F_OR  : ALUOperation = ALU_or;
            F_SLT : ALUOperation = ALU_slt;
	        F_SLL : ALUOperation = ALU_sll;
	        F_MFHI : ALUOperation = ALU_mfhi;
	        F_MFLO : ALUOperation = ALU_mflo;
            default ALUOperation = 3'bxxx;
        endcase
		
        default ALUOperation = 3'bxxx;
    endcase

	if(Signal==6'd27)begin 
		divReset<=1;
	end
	else begin
		divReset<=0;

	end

    end


endmodule









