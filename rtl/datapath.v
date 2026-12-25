`timescale 1ns / 1ps
module datapath(
    input clk,
    input rst,
    output [31:0] pc_out
    );
    wire reg_write;
    wire alu_src;
    wire mem_write;
    wire [1:0] result_src;
    wire is_branch;
    wire is_jump;
    wire [3:0]alu_ctrl;
    reg [31:0] PC;
    wire [31:0] instr;
    instr_memory instr_mem(PC, instr);
    wire [31:0] imm;
    immediate_gen imm_gen(instr, imm);
    control_unit controller(instr[6:0], instr[14:12], instr[30], reg_write, alu_src, mem_write, result_src, is_branch, is_jump, alu_ctrl);
    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] read_data3;
    wire [31:0] result;
    data_memory data_mem(clk , result, read_data2,mem_write, read_data3);
    reg [31:0] data_to_reg;
    always @(*) begin
        data_to_reg = 32'd0;
        case(result_src)
            2'b00: data_to_reg = result;
            2'b01: data_to_reg = read_data3;
            2'b10: data_to_reg = PC + 3'd4;
        endcase
    end
    register_file reg_file(clk, instr[19:15], instr[24:20], instr[11:7], data_to_reg, reg_write, read_data1, read_data2);
    wire zero; 
    alu alu_t(read_data1 ,((alu_src) ? imm : read_data2), alu_ctrl, result, zero);
    always @ (posedge clk) begin
        if(rst)begin
            PC <= 32'd0;
        end else begin
            if(is_branch) begin
                if(zero) PC <= PC + imm;
                else PC <= PC + 3'd4;
            end else if(is_jump) begin
                PC <= PC + imm;
            end else begin
                PC <= PC + 3'd4;
            end
        end
    end
    assign pc_out = PC;
endmodule
