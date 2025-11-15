`timescale 1ns/1ns
module HiLo( clk, DivAns, HiOut, LoOut, reset, Signal );
input clk ;
input reset ;
input [63:0] DivAns ;
input [5:0] Signal ;
output [31:0] HiOut ;
output [31:0] LoOut ;

reg [63:0] HiLo ;
parameter OUT = 6'b111111;

always@( posedge clk or reset )
begin
  if ( reset )
  begin
    HiLo = 64'b0 ;
  end

  else if (Signal == OUT ) begin
 
    HiLo = DivAns ;
	HiLo[63:32] = ( HiLo[63:32] >> 1 ) ;
  end

end

assign HiOut = HiLo[63:32] ;
assign LoOut = HiLo[31:0] ;

endmodule