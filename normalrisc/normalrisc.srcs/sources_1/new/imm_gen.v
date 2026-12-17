module imm_gen(

    input  [31:0] instruction,
    output reg [31:0] imm

);

wire [6:0] opcode;

assign opcode = instruction[6:0];

always @(*)
begin

case(opcode)

7'b0010011,
7'b0000011,
7'b1100111:
begin
    // I-Type
    imm = {{20{instruction[31]}},instruction[31:20]};
end

7'b0100011:
begin
    // S-Type
    imm = {{20{instruction[31]}},instruction[31:25],instruction[11:7]};
end

7'b1100011:
begin
    // B-Type
    imm = {{19{instruction[31]}},
            instruction[31],
            instruction[7],
            instruction[30:25],
            instruction[11:8],
            1'b0};
end

7'b0110111,
7'b0010111:
begin
    // U-Type
    imm = {instruction[31:12],12'b0};
end

7'b1101111:
begin
    // J-Type
    imm = {{11{instruction[31]}},
            instruction[31],
            instruction[19:12],
            instruction[20],
            instruction[30:21],
            1'b0};
end

default:
begin
    imm = 32'b0;
end

endcase

end

endmodule