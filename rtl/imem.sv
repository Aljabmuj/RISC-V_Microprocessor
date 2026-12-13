/**************************************************************************************
Name: Sami Aljabery
File: imem.sv
Date: 12/12/2026
Description: This is my implementation of the instruction memory module. 
**************************************************************************************/

module imem(
    input logic [31:0] a, //address
    output logic [31:0] rd //destination register
); 

logic [31:0] mem [63:0]; //64 entries, 32-bits wide 

initial begin
    $readmemh("tb/riscvtest.txt", mem); //riscvtest.txt is directly from Digital Design and Computer Architecture: RISC-V Edition authored by David Harris and Sarah Harris
end
assign rd = mem[a[31:2]]; //PC is a byte address, dividing by 4 (dropping the two lowest bits) gives the word index
endmodule 