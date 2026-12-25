`timescale 1ns / 1ps
module register_file(
    input clk,
    input [4:0] rs1,
    input [4:0] rs2,
    input [4:0] rd,
    input [31:0] write_data,
    input reg_write,
    output [31:0] read_data1,
    output [31:0] read_data2
    );
    reg [31:0] file [0:31];
    assign read_data1 = (rs1 == 5'd0) ? 32'd0 : file[rs1];
    assign read_data2 = (rs2 == 5'd0) ? 32'd0 : file[rs2];
    always @ (posedge clk) begin
        if(reg_write) begin
            if(rd != 5'd0) begin
                file[rd] <= write_data;
            end
        end
    end
endmodule
