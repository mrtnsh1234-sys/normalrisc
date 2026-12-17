`timescale 1ns/1ps

module control_unit_tb;

reg [6:0] opcode;

wire regWrite;
wire memRead;
wire memWrite;
wire memToReg;
wire aluSrc;
wire branch;
wire jump;
wire [1:0] aluOp;


control_unit uut(

    .opcode(opcode),

    .regWrite(regWrite),
    .memRead(memRead),
    .memWrite(memWrite),
    .memToReg(memToReg),
    .aluSrc(aluSrc),
    .branch(branch),
    .jump(jump),
    .aluOp(aluOp)

);


initial
begin

    // R-Type
    opcode = 7'b0110011;
    #10;

    // I-Type / ADDI
    opcode = 7'b0010011;
    #10;

    // LOAD
    opcode = 7'b0000011;
    #10;

    // STORE
    opcode = 7'b0100011;
    #10;

    // BRANCH
    opcode = 7'b1100011;
    #10;

    // JAL
    opcode = 7'b1101111;
    #10;

    $finish;

end

endmodule