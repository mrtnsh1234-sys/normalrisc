`timescale 1ns/1ps

module data_memory_tb;

reg clk;

reg memRead;
reg memWrite;

reg [31:0] address;
reg [31:0] writeData;

wire [31:0] readData;


data_memory uut(

    .clk(clk),

    .memRead(memRead),
    .memWrite(memWrite),

    .address(address),
    .writeData(writeData),

    .readData(readData)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;

    memRead  = 0;
    memWrite = 0;

    address   = 0;
    writeData = 0;


    // Write 15 at address 0
    #10;

    memWrite = 1;
    address = 32'd0;
    writeData = 32'd15;

    #10;


    // Stop writing
    memWrite = 0;


    // Read address 0
    memRead = 1;

    #10;


    // Write 25 at address 4
    memRead  = 0;
    memWrite = 1;

    address = 32'd4;
    writeData = 32'd25;

    #10;


    // Read address 4
    memWrite = 0;
    memRead  = 1;

    #10;


    $finish;

end

endmodule