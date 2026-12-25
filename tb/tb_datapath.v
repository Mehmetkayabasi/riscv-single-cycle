`timescale 1ns / 1ps
module tb_datapath();
reg clk;
reg rst;
wire [31:0] pc_out;
always #5 clk = ~clk;
datapath uut(clk,rst,pc_out);
integer i;
initial begin
    $monitor("t=%0t PC=%0d", $time, pc_out);
    clk = 0; rst = 1; #10;
    rst = 0; #300;
    for (i = 1; i < 18; i = i + 1)
        $display("x%0d = %0d", i, $signed(uut.reg_file.file[i]));
    $display("mem[0] = %0d, mem[1] = %0d", uut.data_mem.data_mem[0], uut.data_mem.data_mem[1]);
    $finish;
end
endmodule
