`timescale 1ns / 1ps
module alu(
    input [31:0] a,
    input [31:0] b,
    input [3:0] alu_ctrl,
    /*
    0000 - ADD, 0001 - SUB, 0010 AND, 0011 OR, 0111 XOR, 1000 SLT, 1001 SLL, 1010 SRL, 1011 SRA
    */
    output reg [31:0] result,
    output reg zero
    );
    always @(*) begin
        if(alu_ctrl[3] == 0)begin
            if(alu_ctrl[2] == 1) begin
                result = a ^ b;
            end else begin
                case(alu_ctrl[1:0])
                2'b00:result = a + b;
                2'b01:result = a - b;
                2'b10: result = a & b; 
                2'b11: result = a | b;
                default: result = 32'b0;
                endcase
            end
        end else begin
            case(alu_ctrl[1:0])
                2'b00:begin
                   if(a[31] != b[31]) begin
                        if(a[31] == 1) result = 1;
                        else result = 0;
                   end else begin
                        if(a < b) result = 1;
                        else result = 0;
                   end
                end
                2'b01:result = a << (b[4:0]);
                2'b10:result = a >> (b[4:0]);
                2'b11:begin
                    if(a[31] == 1) begin
                        result = (a >>  b[4:0]) | ~(32'hFFFFFFFF >> b[4:0]);
                    end else begin
                        result = a >> b[4:0];
                    end
                end
                default: result = 32'b0;
            endcase
        end
        if(result == 0) begin
            zero = 1;
        end else begin
            zero = 0;
        end
    end
endmodule
