`timescale 1ns / 1ps
module control_unit(
    input [6:0] opcode,
    input [2:0]funct3,
    input funct7_5,
    output reg_write,
    output alu_src,
    output mem_write,
    output [1:0] result_src,
    output is_branch,
    output is_jump,
    output reg [3:0]alu_ctrl
    );
    assign reg_write = (opcode == 7'b0110011 | opcode == 7'b0010011 | opcode == 7'b0000011 | opcode == 7'b1101111) ?  1 : 0; 
    assign alu_src = (opcode == 7'b0010011 | opcode == 7'b0000011 | opcode == 7'b0100011) ? 1 : 0;
    assign mem_write =  (opcode == 7'b0100011) ? 1 : 0;
    assign result_src[1] = (opcode == 7'b1101111) ? 1 : 0;
    assign result_src[0] = (opcode == 7'b0000011) ? 1 : 0;
    assign is_branch = (opcode == 7'b1100011) ? 1 : 0;
    assign is_jump = (opcode == 7'b1101111) ? 1 : 0;
    always @ (*) begin
        alu_ctrl = 4'b0000;
        case(opcode)
            7'b0110011:begin
                case(funct3)
                    3'b000:begin
                        if(funct7_5) alu_ctrl = 4'b0001;
                        else alu_ctrl = 4'b0000;
                    end
                    3'b111:begin
                        alu_ctrl = 4'b0010;
                    end
                    3'b110:begin
                        alu_ctrl = 4'b0011;
                    end
                    3'b010:begin
                        alu_ctrl = 4'b1000;
                    end
                    3'b100:begin
                        alu_ctrl = 4'b0111;
                    end
                    3'b001:begin
                        alu_ctrl = 4'b1001;
                    end
                    3'b101:begin
                        if(!funct7_5) alu_ctrl = 4'b1010;
                        else alu_ctrl = 4'b1011;
                    end
                endcase
            end
            7'b1100011:begin
                alu_ctrl = 4'b0001;
            end
            default: alu_ctrl = 4'b0000;
        endcase
    end
endmodule
