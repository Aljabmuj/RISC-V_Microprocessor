/**************************************************************************************
Name: Sami Aljabery
File: regfile.sv
Date: 12/03/2026
Description: This file contains an array of 32 general purpose registers responsible
for holding the instructions required for RISC-V. There is two read ports and one 
write port. For RV32I, register r0 is hardwired to zero. The design choices done here 
is to ensure r0 has an address of zero without needing a reset. The design choice is based
on the register file implementation from Digital Design and Computer Archiecture
 by David Harris and Sarah Harris.      
**************************************************************************************/

module regfile( 
input logic clk, 
input logic we, //write enable 
input logic [4:0] ra1, ra2, wa, //read address of rs1 and rs2 and write address of rd from the 5-bit index 
input logic [31:0] w_data, //the data value of rd (wa)
output logic [31:0] rd1, rd2 //values of rs1 and rs2 
); 

reg [31:0] rf [31:0]; //create 32 registers that are 32-bit each

always_ff@(posedge clk)
    if (we)  //if write enable is set
        rf[wa] <= w_data; //write the data to the chosen address

assign rd1 = (ra1 != 0) ? rf[ra1] : 0; //handle reads by accessing ra1 and ra2 
assign rd2 = (ra2 != 0) ? rf[ra2] : 0;  //if the address is zero, read zero. Else, read the respective address

endmodule 
