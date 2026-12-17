module data_memory(

    input clk,

    input memRead,
    input memWrite,

    input [31:0] address,
    input [31:0] writeData,

    output reg [31:0] readData

);

reg [31:0] memory [0:255];

integer i;

initial
begin

    for(i = 0; i < 256; i = i + 1)
        memory[i] = 32'd0;

end


// --------------------------
// WRITE OPERATION
// --------------------------

always @(posedge clk)
begin

    if(memWrite)
        memory[address[9:2]] <= writeData;

end


// --------------------------
// READ OPERATION
// --------------------------

always @(*)
begin

    if(memRead)
        readData = memory[address[9:2]];
    else
        readData = 32'd0;

end

endmodule