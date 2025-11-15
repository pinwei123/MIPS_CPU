`timescale 1ns/1ns
module Divider( clk, dataA, dataB, dataOut, reset );
input clk ;
input reset ;
input [31:0] dataA ;
input [31:0] dataB ;
output [63:0] dataOut ;


//   DIVU  : 27
reg [31:0] i = 32'b0 ;
reg [63:0] temp = 64'b0 ;
reg [31:0] count = 32'd0 ;
reg busy ;
reg [31:0] b = 32'b0 ; 
reg [31:0] tempb = 32'b0 ;


parameter DIVU = 6'b011011;
parameter OUT = 6'b111111;





always@( posedge clk or reset )
begin
        if ( reset )
        begin
                temp <= 64'b0 ;
				count = 32'd33 ;
				b <= 32'b0 ;
				tempb <= 32'b0 ;
				busy <= 1'b0 ;
				//i <= 32'b0 ;
        end

//reset�T�� �p�G�Oreset�N���k0

		
		else begin //reset == 0
			if (count != 0) begin
				if ( busy == 1'b0 ) begin

					//i = 32'b0 ;
					b = dataB ;

					temp = {32'b0, dataA} ;
					busy = 1'b1 ;
					temp = ( temp << 1 ) ;
					//i = i + 1 ;
					count = count - 1 ;
					temp[63:32] = temp[63:32] - b ;
					//$display( "first %d hhhhhhhh %d tttttt %d and b is %d \n", temp[63:32], temp[31:0], $time/10, b ) ;
					
					
					
					if( temp[63] == 0 ) begin
						
						temp = (temp << 1) ;
						temp[0] = 1 ;
						//i = i + 1 ;
						count = count - 1 ;
						//$display( "%d I am b00000 yes yes i is:%d \n", $time/10, i ) ;
						//$display( "%d hhhhhhhh %d tttttt %d \n", temp[63:32], temp[31:0], $time/10 ) ;
					end
					else begin
						temp[63:32] = temp[63:32] + b ;
						
						temp = (temp << 1) ;
						temp[0] = 0 ;
						//i = i + 1 ;
						count = count - 1 ;
						//$display( "%d I am b00000 no no i is:%d \n", $time/10, i ) ;
						//$display( "%d hhhhhhhh %d tttttt %d \n", temp[63:32], temp[31:0], $time/10 ) ;
					end 
					
					
					
				end
				else begin
					temp[63:32] = temp[63:32] - b ;
					
					if( temp[63] == 0 ) begin
						
						temp = (temp << 1) ;
						temp[0] = 1 ;
						//i = i + 1 ;
						count = count - 1 ;
						//$display( "%d I am b11111 yes yes i is:%d \n", $time/10, i ) ;
						//$display( "%d hhhhhhhh %d tttttt %d \n", temp[63:32], temp[31:0], $time/10 ) ;
						
						
					end
					else begin
						temp[63:32] = temp[63:32] + b ;
						
						temp = (temp << 1) ;
						temp[0] = 0 ;
						//i = i + 1 ;
						count = count - 1 ;
						//$display( "%d I am b11111 no no i is:%d \n", $time/10, i ) ;
						//$display( "%d hhhhhhhh %d tttttt %d \n", temp[63:32], temp[31:0], $time/10 ) ;
					end
				end
			end
		end
  		
		if (count == 0)begin
		
			temp = temp ;
			busy = 1'b0 ;
			//$display( "%d aaaaaaaaa %d i is:%d \n", i, $time/10, i ) ;
			//$display( "final %d hhhhhhhh %d tttttt %d \n", temp[63:32], temp[31:0], $time/10 ) ;
		end
		
end
/*
���k�B��
OUT�������O�n��control���A���O�A�~����⵪�׿�X��HILO�Ȧs��
*/


assign dataOut = temp ;

endmodule