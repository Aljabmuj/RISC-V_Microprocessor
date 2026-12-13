/**************************************************************************************
Name: Sami Aljabery
File: mux2.sv
Date: 12/05/2026
Description: This is a 3:1 multiplexer module.
**************************************************************************************/

module mux3 #(parameter WIDTH = 32)( //added parameter
    input logic [1:0] s, //updated to have multi-bit select
    input logic [WIDTH-1:0] d0,d1,d2,
    output logic [WIDTH-1:0] y
);
    assign y = s[1] ? d2: (s[0] ? d1: d0); 
endmodule 

