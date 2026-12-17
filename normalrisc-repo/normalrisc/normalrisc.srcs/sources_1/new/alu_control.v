module alu_control(

    input [1:0] aluOp,
    input [6:0] opcode,
    input [2:0] funct3,
    input [6:0] funct7,

    output reg [3:0] aluControl

);

always @(*)
begin

    aluControl = 4'b0000;

    case(aluOp)

        // LOAD / STORE
        // Address calculation using ADD
        2'b00:
        begin
            aluControl = 4'b0010;
        end


        // BRANCH
        // Comparison using SUB
        2'b01:
        begin
            aluControl = 4'b0110;
        end


        // R-Type / I-Type
        2'b10:
        begin

            case(opcode)

                // R-Type
                7'b0110011:
                begin

                    case(funct3)

                        3'b000:
                        begin
                            if(funct7 == 7'b0100000)
                                aluControl = 4'b0110; // SUB
                            else
                                aluControl = 4'b0010; // ADD
                        end

                        3'b111:
                            aluControl = 4'b0000; // AND

                        3'b110:
                            aluControl = 4'b0001; // OR

                        3'b100:
                            aluControl = 4'b0011; // XOR

                        3'b010:
                            aluControl = 4'b0111; // SLT

                        default:
                            aluControl = 4'b0000;

                    endcase

                end


                // I-Type
                7'b0010011:
                begin

                    case(funct3)

                        3'b000:
                            aluControl = 4'b0010; // ADDI

                        3'b111:
                            aluControl = 4'b0000; // ANDI

                        3'b110:
                            aluControl = 4'b0001; // ORI

                        3'b100:
                            aluControl = 4'b0011; // XORI

                        3'b010:
                            aluControl = 4'b0111; // SLTI

                        default:
                            aluControl = 4'b0000;

                    endcase

                end


                default:
                    aluControl = 4'b0000;

            endcase

        end


        default:
            aluControl = 4'b0000;

    endcase

end

endmodule