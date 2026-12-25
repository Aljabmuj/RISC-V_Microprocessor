/**************************************************************************************
Name: Sami Aljabery
File: datapath.sv
Date: 12/22/2026
Description: This file is the datapath of the RISC-V microprocessor. This connects 
with the control unit. 
**************************************************************************************/

module datapath(
    input logic clk, reset, 
    output logic [31:0] pc, 
    input logic [31:0] instr, readdata,
    input logic [3:0] alu_control, 
    input logic [1:0] resultsrc,
    input logic pc_src,  alusrc, regwrite,
    output logic zero,
    output logic [31:0] alu_res, writedata
); 

logic [31:0] pc_next, pc_4, pc_target; 
logic [31:0] imm_ext, srcA, srcB, res; 

//Create PC logic
pcreg pcr(.clk(clk), .reset(reset), .d(pc_next), .q(pc)); 
adder pcplus4(.a(pc), .b(32'd4), .y(pc_4)); 
adder pcbranch(.a(pc), .b(imm_ext), .y(pc_target));
mux2 pm(.s(pc_src), .d0(pc_4), .d1(pc_target),  .y(pc_next)); //PC mux

//handle the register file 
regfile regs(.clk(clk), .we(regwrite), .ra1(instr[19:15]),  .ra2(instr[24:20]), 
           .wa(instr[11:7]), .w_data(res), .rd1(srcA), .rd2(writedata));

//the immediate generator (Sign Extend Unit)
imm_gen imm( .instr(instr), .imm_ext(imm_ext) );

//ALU logic
mux2 muxsrc( .s(alusrc), .d0(writedata), .d1(imm_ext), .y(srcB));
alu alu(.rs1(srcA), .rs2(srcB), .control(alu_control), .alu_res(alu_res), .zero(zero) );
mux3 resmux(.s(resultsrc), .d0(alu_res), .d1(readdata), .d2(pc_4), .y(res));

endmodule

