`timescale 1ns/1ps

module alu_tb;

reg [31:0] A;
reg [31:0] B;
reg [3:0] aluControl;

wire [31:0] result;
wire zero;


alu uut(

    .A(A),
    .B(B),
    .aluControl(aluControl),

    .result(result),
    .zero(zero)

);


initial
begin

    // ADD
    A = 32'd20;
    B = 32'd10;
    aluControl = 4'b0010;

    #10;


    // SUB
    A = 32'd20;
    B = 32'd10;
    aluControl = 4'b0110;

    #10;


    // AND
    A = 32'hF0F0F0F0;
    B = 32'h0FF00FF0;
    aluControl = 4'b0000;

    #10;


    // OR
    aluControl = 4'b0001;

    #10;


    // XOR
    A = 32'hAAAA5555;
    B = 32'h5555AAAA;
    aluControl = 4'b0011;

    #10;


    // SLT
    A = 32'd5;
    B = 32'd10;
    aluControl = 4'b0111;

    #10;


    // Zero flag
    A = 32'd15;
    B = 32'd15;
    aluControl = 4'b0110;

    #10;


    $finish;

end

endmodule