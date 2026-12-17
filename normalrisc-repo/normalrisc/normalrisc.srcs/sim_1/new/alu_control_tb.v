`timescale 1ns/1ps

module alu_control_tb;

reg [1:0] aluOp;
reg [6:0] opcode;
reg [2:0] funct3;
reg [6:0] funct7;

wire [3:0] aluControl;


alu_control uut(

    .aluOp(aluOp),
    .opcode(opcode),
    .funct3(funct3),
    .funct7(funct7),

    .aluControl(aluControl)

);


initial
begin

    // LOAD / STORE -> ADD
    aluOp  = 2'b00;
    opcode = 7'b0000011;
    funct3 = 3'b000;
    funct7 = 7'b0000000;

    #10;


    // BRANCH -> SUB
    aluOp = 2'b01;

    #10;


    // R-Type ADD
    aluOp  = 2'b10;
    opcode = 7'b0110011;
    funct3 = 3'b000;
    funct7 = 7'b0000000;

    #10;


    // R-Type SUB
    funct7 = 7'b0100000;

    #10;


    // R-Type AND
    funct3 = 3'b111;
    funct7 = 7'b0000000;

    #10;


    // R-Type OR
    funct3 = 3'b110;

    #10;


    // R-Type XOR
    funct3 = 3'b100;

    #10;


    // R-Type SLT
    funct3 = 3'b010;

    #10;


    // ADDI
    opcode = 7'b0010011;
    funct3 = 3'b000;

    #10;


    // ANDI
    funct3 = 3'b111;

    #10;


    // ORI
    funct3 = 3'b110;

    #10;


    // XORI
    funct3 = 3'b100;

    #10;


    // SLTI
    funct3 = 3'b010;

    #10;


    $finish;

end

endmodule