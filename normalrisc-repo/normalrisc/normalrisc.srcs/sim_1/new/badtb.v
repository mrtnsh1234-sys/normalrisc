`timescale 1ns/1ps

module branch_adder_tb;

reg [31:0] pc;
reg [31:0] imm;

wire [31:0] branch_address;


branch_adder uut(

    .pc(pc),
    .imm(imm),

    .branch_address(branch_address)

);


initial
begin

    // Positive branch
    pc  = 32'd100;
    imm = 32'd16;

    #10;


    // Backward branch
    pc  = 32'd100;
    imm = -32'd8;

    #10;


    // Another branch
    pc  = 32'd200;
    imm = 32'd32;

    #10;


    // Zero immediate
    pc  = 32'd300;
    imm = 32'd0;

    #10;


    $finish;

end

endmodule