`timescale 1ns/1ps

module register_tb;

reg clk;
reg regWrite;

reg [4:0] rs1;
reg [4:0] rs2;
reg [4:0] rd;

reg [31:0] writeData;

wire [31:0] readData1;
wire [31:0] readData2;


register_file uut(

    .clk(clk),
    .regWrite(regWrite),

    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),

    .writeData(writeData),

    .readData1(readData1),
    .readData2(readData2)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;
    regWrite = 0;

    rs1 = 0;
    rs2 = 0;
    rd = 0;
    writeData = 0;


    // Write 5 into x1
    #10;

    regWrite = 1;
    rd = 5'd1;
    writeData = 32'd5;

    #10;


    // Write 10 into x2
    rd = 5'd2;
    writeData = 32'd10;

    #10;


    // Stop writing
    regWrite = 0;

    // Read x1 and x2
    rs1 = 5'd1;
    rs2 = 5'd2;

    #10;


    $finish;

end

endmodule