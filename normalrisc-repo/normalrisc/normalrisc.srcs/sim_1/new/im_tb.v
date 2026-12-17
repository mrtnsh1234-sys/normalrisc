`timescale 1ns/1ps

module imm_gen_tb;

reg [31:0] instruction;

wire [31:0] imm;

imm_gen uut(

.instruction(instruction),

.imm(imm)

);

initial
begin

// ADDI x1,x0,5
instruction = 32'h00500093;

#10;

// LW x4,0(x0)
instruction = 32'h00002203;

#10;

// SW x3,0(x0)
instruction = 32'h00302023;

#10;

$finish;

end

endmodule