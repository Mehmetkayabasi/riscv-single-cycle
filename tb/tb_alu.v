`timescale 1ns / 1ps
module tb_alu();
reg [31:0] a;
reg [31:0] b;
reg [3:0] alu_ctrl;
wire [31:0] result;
wire zero;
alu uut(a,b,alu_ctrl,result,zero);
initial begin
    a =32'd5; b =32'd5;alu_ctrl = 4'b0001;#10;
    a =32'hFFFFFFFF; b =32'd5;alu_ctrl = 4'b1000;#10; 
    a =32'hFFFFFFFA; b =32'hFFFFFFFF;alu_ctrl = 4'b1000;#10;
    a =32'h80000000; b =32'd4;alu_ctrl = 4'b1011;#10;  
    a =32'd5; b =32'd0;alu_ctrl = 4'b1001;#10;             
end
endmodule
