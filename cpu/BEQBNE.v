module BEQBNE( opcode, zero, out_zero );

    parameter BEQ = 6'd4;
    parameter BNE = 6'd5;

    input  [5:0] opcode;
    input zero;
    output out_zero ;

    assign out_zero = (opcode == BEQ && zero == 1) ? 1'b1 :
		              (opcode == BNE && zero != 1) ? 1'b1 : 1'b0;

endmodule