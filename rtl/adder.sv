/**************************************************************************************
Name: Sami Aljabery
File: adder.sv
Date: 12/12/2026
Description: This is an adder module. It will be used to add the PC register by 4. 
**************************************************************************************/

module adder(
    input logic [31:0] a, b,
    output logic [31:0] y
    ); 

    assign y = a + b; 

endmodule
