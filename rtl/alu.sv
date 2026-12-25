/**************************************************************************************
Name: Sami Aljabery
File: alu.sv
Date: 12/03/2026
Description: Starting with single cycle RV32I, the plan is to start with 10 intructions. 
The 10 instructions are ADD, SUB, SLL, SLT, SLTU, XOR, SRL, SRA, OR, and AND. 
**************************************************************************************/

module alu(input logic [31:0] rs1, rs2, //Two inputs
           input logic [3:0] control,   //Control signal to determine opcode operation, funct3 + bit 5 of funct7
           output logic [31:0] alu_res, //the result 
           output logic zero //used for BEQ right now
           ); 

        always_comb
            case(control)
            4'b0000: alu_res = rs1 + rs2; //ADD operation
            4'b1000: alu_res = rs1 - rs2; //SUB operation
            4'b0001: alu_res = rs1 << rs2[4:0]; //SLL operation (Shift Left Logical)
            4'b0010: alu_res = $signed(rs1) < $signed(rs2); //SLT (Set Less Than Signed)
            4'b0011: alu_res = rs1 < rs2; //STLU (Set Less Than Unsigned)
            4'b0100: alu_res = rs1 ^ rs2; //XOR operation 
            4'b0101: alu_res = rs1 >> rs2[4:0]; //SRL operation (Shift Right Logical)
            4'b1101: alu_res = $signed(rs1) >>> rs2[4:0]; //SRA operation (Shift Right Arithmetic)
            4'b0110: alu_res = rs1 | rs2; //OR operation
            4'b0111: alu_res = rs1 & rs2; //AND operation
            default: alu_res = 32'd0; //The default case in this scenario will always be zero, works with Verilator
            endcase 

            assign zero = (alu_res == 32'd0);
endmodule

