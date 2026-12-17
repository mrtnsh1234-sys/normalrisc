module control_unit(

    input [6:0] opcode,

    output reg regWrite,
    output reg memRead,
    output reg memWrite,
    output reg memToReg,
    output reg aluSrc,
    output reg branch,
    output reg jump,
    output reg [1:0] aluOp

);

always @(*)
begin

    // Default values
    regWrite = 0;
    memRead  = 0;
    memWrite = 0;
    memToReg = 0;
    aluSrc   = 0;
    branch   = 0;
    jump     = 0;
    aluOp    = 2'b00;

    case(opcode)

        // R-Type
        7'b0110011:
        begin
            regWrite = 1;
            aluSrc   = 0;
            aluOp    = 2'b10;
        end

        // I-Type / ADDI
        7'b0010011:
        begin
            regWrite = 1;
            aluSrc   = 1;
            aluOp    = 2'b10;
        end

        // LOAD
        7'b0000011:
        begin
            regWrite = 1;
            memRead  = 1;
            memToReg = 1;
            aluSrc   = 1;
            aluOp    = 2'b00;
        end

        // STORE
        7'b0100011:
        begin
            memWrite = 1;
            aluSrc   = 1;
            aluOp    = 2'b00;
        end

        // BRANCH
        7'b1100011:
        begin
            branch = 1;
            aluSrc = 0;
            aluOp  = 2'b01;
        end

        // JAL
        7'b1101111:
        begin
            jump     = 1;
            regWrite = 1;
        end

    endcase

end

endmodule