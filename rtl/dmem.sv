/**************************************************************************************
Name: Sami Aljabery
File: dmem.sv
Date: 12/12/2026
Description: This is my implementation of the data memory module. 
**************************************************************************************/

module dmem(
    input logic clk, we, //clock signal write enable
    input logic [31:0] a, wd, //data address, write data
    output logic [31:0] rd //read data
);

logic [31:0] mem [63:0]; //64 entries, 32-bits wide 
assign rd = mem[a[31:2]]; // dividing by 4 (dropping the two lowest bits) gives the word index

always_ff@(posedge clk) //reads are combinational, writes are sequential
    if(we) mem[a[31:2]] <= wd; //if we, data is written into the address on the rising edge
endmodule