`timescale 1ns / 1ps
module tb_immediate();
    reg [31:0] instr;
    wire [31:0] imm;
    immediate_gen uut(instr,imm);
    initial begin
        instr = {25'd340, 7'b0010011};#10;
        instr = {25'd2789, 7'b0000011};#10;
        instr = {25'd5670, 7'b0100011};#10;
        instr = {25'd244, 7'b1100011};#10;
        instr = {25'd6543, 7'b1101111};#10;
    end
endmodule
