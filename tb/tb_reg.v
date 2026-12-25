`timescale 1ns / 1ps
module tb_reg();
    reg clk;
    reg [4:0] rs1,rs2,rd;
    reg [31:0] write_data;
    reg reg_write;
    wire [31:0] read_data1;
    wire [31:0] read_data2;
    register_file uut(clk,rs1,rs2,rd,write_data,reg_write,read_data1,read_data2);
    always #5 clk = ~clk;
    initial begin
        clk = 0; rs1 = 5'd0; rs2 = 5'd13; rd = 5'd3; write_data = 32'd1456; reg_write = 0;#5;
        rs1 = 5'd3; rs2 = 5'd13; rd = 5'd13; write_data = 32'd1456; reg_write = 1;#5;
        rs1 = 5'd3; rs2 = 5'd13; rd = 5'd0; write_data = 32'd1456; reg_write = 1;#5;
        rs1 = 5'd0; rs2 = 5'd3; rd = 5'd0; write_data = 32'd1456; reg_write = 0;#5;
        rs1 = 5'd13; rs2 = 5'd3; rd = 5'd0; write_data = 32'd1456; reg_write = 0;#5;
    end
endmodule
