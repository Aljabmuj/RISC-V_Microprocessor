/**************************************************************************************
Name: Sami Aljabery
File: mux2.sv
Date: 12/05/2026
Description: This is a 2:1 multiplexer module.
**************************************************************************************/

module mux2 #(parameter  WIDTH = 32)( //added a parameter
    input logic s,
    input logic [WIDTH-1:0] d0,d1,
    output logic [WIDTH-1:0] y
);
    assign y = s ? d1: d0; 
endmodule 
