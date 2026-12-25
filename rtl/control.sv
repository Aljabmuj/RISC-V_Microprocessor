/**************************************************************************************
Name: Sami Aljabery
File: control.sv
Date: 12/21/2026
Description: This is my implementation of the control unit module. 
**************************************************************************************/

module control(
    input logic [6:0] opcode, 
    input logic zero,funct7_5,
    input logic [2:0] funct3, 
    output logic [1:0] Resultsrc,
    output logic PCsrc, branch, jump, Memwrite,  ALUsrc, Regwrite,
    output logic [3:0] alu_control
);

logic [10:0] ctrl_sig; //create an array for the control signal

assign {Regwrite, ALUsrc, Memwrite, Resultsrc, branch, alu_control, jump} = ctrl_sig; //designate what each bit is

always_comb begin
    //Format: RegWrite_ALUsrc_Memwrite_Resultsrc_Branch_alu_op_jump
    case(opcode)
    7'b0000011: ctrl_sig = 11'b1_1_0_01_0_0000_0; //lw
    7'b0100011: ctrl_sig = 11'b0_1_1_00_0_0000_0; //sw
    7'b0110011: ctrl_sig = {6'b1_0_0_00_0, funct7_5, funct3, 1'b0};//R-Type
    7'b0010011: ctrl_sig = {6'b1_1_0_00_0, funct7_5 & (funct3 == 3'b101),funct3, 1'b0}; //I-Type (ALU) - andi, etc
    7'b1100011: ctrl_sig = 11'b0_0_0_00_1_1000_0;//beq 
    7'b1101111: ctrl_sig = 11'b1_0_0_10_0_0000_1;//jal
    default: ctrl_sig = 11'b0; 
    endcase
end

assign PCsrc = ((zero & branch) | jump); 
endmodule 
