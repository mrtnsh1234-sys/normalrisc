`timescale 1ns/1ps

module rv32i_cpu_tb;

reg clk;
reg reset;

wire activity_out;


rv32i_cpu uut(

    .clk(clk),
    .reset(reset),

    .activity_out(activity_out)

);


always #5 clk = ~clk;


initial
begin

    clk = 0;
    reset = 1;

    #10;

    reset = 0;

    #200;

    $finish;

end

endmodule