`timescale 1ns/1ns
module ALU_32bit(clk, alu_op, dataA, dataB, shamt, dataOut, Zero, reset );

    input clk, reset;
	input [2:0] alu_op ;
    input [31:0] dataA, dataB;
	input [4:0] shamt ;
	
    output [31:0] dataOut ;
	output Zero ;

    parameter AND = 6'b100100;
    parameter OR  = 6'b100101;
    parameter ADD = 6'b100000;
    parameter SUB = 6'b100010;
    parameter SLT = 6'b101010;
	parameter SLL = 6'b000000;


    wire [31:0] temp_c;
    wire [31:0] sum;
	wire [31:0] HiOut, LoOut;
	wire [63:0] DivAns;
	wire[31:0] ShifterOut;
    wire Set, Binvert, w1, w2;

    assign Binvert = alu_op[2];

    ALU_Slice ALU_Slice_1( .a(dataA[0]), .b(dataB[0]), .cin(Binvert), .Binvert(Binvert), .less(Set), .sel(alu_op), .cout(temp_c[0]), .dataOut(sum[0]) ); // cin according to Binvert
    ALU_Slice ALU_Slice_2( .a(dataA[1]), .b(dataB[1]), .cin(temp_c[0]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[1]), .dataOut(sum[1]) );
    ALU_Slice ALU_Slice_3( .a(dataA[2]), .b(dataB[2]), .cin(temp_c[1]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[2]), .dataOut(sum[2]) );
    ALU_Slice ALU_Slice_4( .a(dataA[3]), .b(dataB[3]), .cin(temp_c[2]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[3]), .dataOut(sum[3]) );
    ALU_Slice ALU_Slice_5( .a(dataA[4]), .b(dataB[4]), .cin(temp_c[3]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[4]), .dataOut(sum[4]) );
    ALU_Slice ALU_Slice_6( .a(dataA[5]), .b(dataB[5]), .cin(temp_c[4]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[5]), .dataOut(sum[5]) );
    ALU_Slice ALU_Slice_7( .a(dataA[6]), .b(dataB[6]), .cin(temp_c[5]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[6]), .dataOut(sum[6]) );
    ALU_Slice ALU_Slice_8( .a(dataA[7]), .b(dataB[7]), .cin(temp_c[6]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[7]), .dataOut(sum[7]) );
    ALU_Slice ALU_Slice_9( .a(dataA[8]), .b(dataB[8]), .cin(temp_c[7]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[8]), .dataOut(sum[8]) );
    ALU_Slice ALU_Slice_10( .a(dataA[9]), .b(dataB[9]), .cin(temp_c[8]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[9]), .dataOut(sum[9]) );
    ALU_Slice ALU_Slice_11( .a(dataA[10]), .b(dataB[10]), .cin(temp_c[9]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[10]), .dataOut(sum[10]) );
    ALU_Slice ALU_Slice_12( .a(dataA[11]), .b(dataB[11]), .cin(temp_c[10]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[11]), .dataOut(sum[11]) );
    ALU_Slice ALU_Slice_13( .a(dataA[12]), .b(dataB[12]), .cin(temp_c[11]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[12]), .dataOut(sum[12]) );
    ALU_Slice ALU_Slice_14( .a(dataA[13]), .b(dataB[13]), .cin(temp_c[12]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[13]), .dataOut(sum[13]) );
    ALU_Slice ALU_Slice_15( .a(dataA[14]), .b(dataB[14]), .cin(temp_c[13]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[14]), .dataOut(sum[14]) );
    ALU_Slice ALU_Slice_16( .a(dataA[15]), .b(dataB[15]), .cin(temp_c[14]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[15]), .dataOut(sum[15]) );
    ALU_Slice ALU_Slice_17( .a(dataA[16]), .b(dataB[16]), .cin(temp_c[15]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[16]), .dataOut(sum[16]) );
    ALU_Slice ALU_Slice_18( .a(dataA[17]), .b(dataB[17]), .cin(temp_c[16]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[17]), .dataOut(sum[17]) );
    ALU_Slice ALU_Slice_19( .a(dataA[18]), .b(dataB[18]), .cin(temp_c[17]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[18]), .dataOut(sum[18]) );
    ALU_Slice ALU_Slice_20( .a(dataA[19]), .b(dataB[19]), .cin(temp_c[18]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[19]), .dataOut(sum[19]) );
    ALU_Slice ALU_Slice_21( .a(dataA[20]), .b(dataB[20]), .cin(temp_c[19]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[20]), .dataOut(sum[20]) );
    ALU_Slice ALU_Slice_22( .a(dataA[21]), .b(dataB[21]), .cin(temp_c[20]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[21]), .dataOut(sum[21]) );
    ALU_Slice ALU_Slice_23( .a(dataA[22]), .b(dataB[22]), .cin(temp_c[21]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[22]), .dataOut(sum[22]) );
    ALU_Slice ALU_Slice_24( .a(dataA[23]), .b(dataB[23]), .cin(temp_c[22]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[23]), .dataOut(sum[23]) );
    ALU_Slice ALU_Slice_25( .a(dataA[24]), .b(dataB[24]), .cin(temp_c[23]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[24]), .dataOut(sum[24]) );
    ALU_Slice ALU_Slice_26( .a(dataA[25]), .b(dataB[25]), .cin(temp_c[24]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[25]), .dataOut(sum[25]) );
    ALU_Slice ALU_Slice_27( .a(dataA[26]), .b(dataB[26]), .cin(temp_c[25]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[26]), .dataOut(sum[26]) );
    ALU_Slice ALU_Slice_28( .a(dataA[27]), .b(dataB[27]), .cin(temp_c[26]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[27]), .dataOut(sum[27]) );
    ALU_Slice ALU_Slice_29( .a(dataA[28]), .b(dataB[28]), .cin(temp_c[27]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[28]), .dataOut(sum[28]) );
    ALU_Slice ALU_Slice_30( .a(dataA[29]), .b(dataB[29]), .cin(temp_c[28]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[29]), .dataOut(sum[29]) );
    ALU_Slice ALU_Slice_31( .a(dataA[30]), .b(dataB[30]), .cin(temp_c[29]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[30]), .dataOut(sum[30]) );
    ALU_Slice_MSB ALU_Slice_32( .a(dataA[31]), .b(dataB[31]), .cin(temp_c[30]), .Binvert(Binvert), .less(1'b0), .sel(alu_op), .cout(temp_c[31]), .Set(Set), .dataOut(sum[31]) );


	Shifter Shifter( .dataA(dataA), .ctrl(shamt), .dataOut(ShifterOut) );

	
	Divider Divider( .clk(clk), .dataA(dataA), .dataB(dataB), .dataOut(DivAns), .reset(reset) );
	HiLo HiLo( .clk(clk), .DivAns(DivAns), .HiOut(HiOut), .LoOut(LoOut), .reset(reset) );

    assign dataOut = (alu_op == 3'b011 )?ShifterOut:
				(alu_op==3'b100)?HiOut:
				(alu_op==3'b101)?LoOut:
				sum;
	
	assign Zero = (dataOut == 32'd0)? 1'd1:1'd0 ;

endmodule