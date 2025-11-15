`timescale 1ns/1ns
module Shifter( dataA, ctrl, dataOut );

input [31:0] dataA ;
input [4:0] ctrl ;
output [31:0] dataOut ;

wire [31:0] temp, out ;
wire [31:0] temp1,temp2,temp3,temp4;
parameter SLL = 6'b000000; // 0, ¥ª²¾

 SLL1 s0( .sel(ctrl[0]), .din(dataA[31:0]), .dout(temp[31:0]) ) ;
 SLL2 s1( .sel(ctrl[1]), .din(temp[31:0]), .dout(temp1[31:0]) ) ;
 SLL4 s2( .sel(ctrl[2]), .din(temp1[31:0]), .dout(temp2[31:0]) ) ;
 SLL8 s3( .sel(ctrl[3]), .din(temp2[31:0]), .dout(temp3[31:0]) ) ;
 SLL16 s4( .sel(ctrl[4]), .din(temp3[31:0]), .dout(out[31:0]) ) ;


assign dataOut = out ;

endmodule