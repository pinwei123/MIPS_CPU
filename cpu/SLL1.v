module SLL1( sel, din, dout ) ;

 input sel ;
 input[31:0] din ;
 output [31:0] dout ;
 
 wire [31:0] out ;

 mux2X1  b31 (.in0(din[31]),.in1(din[30]),.sel(sel),.out(out[31]));
 mux2X1  b30 (.in0(din[30]),.in1(din[29]),.sel(sel),.out(out[30]));

 mux2X1  b29 (.in0(din[29]),.in1(din[28]),.sel(sel),.out(out[29]));
 mux2X1  b28 (.in0(din[28]),.in1(din[27]),.sel(sel),.out(out[28]));
 mux2X1  b27 (.in0(din[27]),.in1(din[26]),.sel(sel),.out(out[27]));
 mux2X1  b26 (.in0(din[26]),.in1(din[25]),.sel(sel),.out(out[26]));
 mux2X1  b25 (.in0(din[25]),.in1(din[24]),.sel(sel),.out(out[25]));
 mux2X1  b24 (.in0(din[24]),.in1(din[23]),.sel(sel),.out(out[24]));
 mux2X1  b23 (.in0(din[23]),.in1(din[22]),.sel(sel),.out(out[23]));
 mux2X1  b22 (.in0(din[22]),.in1(din[21]),.sel(sel),.out(out[22]));
 mux2X1  b21 (.in0(din[21]),.in1(din[20]),.sel(sel),.out(out[21]));
 mux2X1  b20 (.in0(din[20]),.in1(din[19]),.sel(sel),.out(out[20]));

 mux2X1  b19 (.in0(din[19]),.in1(din[18]),.sel(sel),.out(out[19]));
 mux2X1  b18 (.in0(din[18]),.in1(din[17]),.sel(sel),.out(out[18]));
 mux2X1  b17 (.in0(din[17]),.in1(din[16]),.sel(sel),.out(out[17]));
 mux2X1  b16 (.in0(din[16]),.in1(din[15]),.sel(sel),.out(out[16]));
 mux2X1  b15 (.in0(din[15]),.in1(din[14]),.sel(sel),.out(out[15]));
 mux2X1  b14 (.in0(din[14]),.in1(din[13]),.sel(sel),.out(out[14]));
 mux2X1  b13 (.in0(din[13]),.in1(din[12]),.sel(sel),.out(out[13]));
 mux2X1  b12 (.in0(din[12]),.in1(din[11]),.sel(sel),.out(out[12]));
 mux2X1  b11 (.in0(din[11]),.in1(din[10]),.sel(sel),.out(out[11]));
 mux2X1  b10 (.in0(din[10]),.in1(din[9]),.sel(sel),.out(out[10]));

 mux2X1  b9 (.in0(din[9]),.in1(din[8]),.sel(sel),.out(out[9]));
 mux2X1  b8 (.in0(din[8]),.in1(din[7]),.sel(sel),.out(out[8]));
 mux2X1  b7 (.in0(din[7]),.in1(din[6]),.sel(sel),.out(out[7]));
 mux2X1  b6 (.in0(din[6]),.in1(din[5]),.sel(sel),.out(out[6]));
 mux2X1  b5 (.in0(din[5]),.in1(din[4]),.sel(sel),.out(out[5]));
 mux2X1  b4 (.in0(din[4]),.in1(din[3]),.sel(sel),.out(out[4]));
 mux2X1  b3 (.in0(din[3]),.in1(din[2]),.sel(sel),.out(out[3]));
 mux2X1  b2 (.in0(din[2]),.in1(din[1]),.sel(sel),.out(out[2]));
 mux2X1  b1 (.in0(din[1]),.in1(din[0]),.sel(sel),.out(out[1]));
 mux2X1  b0 (.in0(din[0]),.in1(1'b0),.sel(sel),.out(out[0]));
 
 assign dout = out;

endmodule