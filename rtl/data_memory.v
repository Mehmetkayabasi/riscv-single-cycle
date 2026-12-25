`timescale 1ns / 1ps
module data_memory(
    input clk,
    input [31:0] addr,
    input [31:0] write_data,
    input mem_write,
    output [31:0] read_data    
    );
    reg [31:0] data_mem [0:255];
    assign read_data = data_mem[addr[9:2]];
    always @ (posedge clk) begin
        if(mem_write) begin
            data_mem[addr[9:2]] <= write_data;
        end
    end
endmodule
