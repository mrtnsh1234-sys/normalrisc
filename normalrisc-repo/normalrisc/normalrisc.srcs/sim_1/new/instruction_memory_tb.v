`timescale 1ns/1ps

module instruction_memory_tb;

reg  [31:0] address;
wire [31:0] instruction;


// DUT
instruction_memory uut(

    .address(address),
    .instruction(instruction)

);


initial
begin

    // Address 0 -> memory[0]
    address = 32'd0;
    #10;

    // Address 4 -> memory[1]
    address = 32'd4;
    #10;

    // Address 8 -> memory[2]
    address = 32'd8;
    #10;

    // Address 12 -> memory[3]
    address = 32'd12;
    #10;

    // Address 16 -> memory[4]
    address = 32'd16;
    #10;

    // Address 20 -> memory[5] = NOP
    address = 32'd20;
    #10;

    // Address 24 -> memory[6] = NOP
    address = 32'd24;
    #10;

    $finish;

end

endmodule