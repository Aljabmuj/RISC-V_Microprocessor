/**************************************************************************************
Name: Sami Aljabery
File: imm_gen_tb.v
Date: 12/10/2026
Description: This is a testbench for the Immediate Generator (Sign Extend Unit). 
**************************************************************************************/
 
module imm_gen_tb(); 

logic [31:0] instr, imm_ext;  //the instruction and the output sign extended

int error = 0; 
int pass = 0; 

imm_gen dut(.instr(instr), .imm_ext(imm_ext));

task check(input [31:0] instr_in, input [31:0] exp, input string label); //task to compare expected vs output
instr = instr_in; 
#1; 
if(imm_ext !== exp) begin
    $display("FAIL: %s opcode=%b instr=%h  imm_ext=%h Expected=%h", label, instr[6:0], instr, imm_ext, exp); 
    error = error + 1; //increment the error counter 
end else begin
    $display("PASS: %s opcode=%b instr=%h imm_ext=%h", label, instr[6:0], instr, imm_ext); 
    pass = pass + 1; //increment the pass counter
end
endtask

initial begin 

    //I-Type - imm[31:20]
    check(32'hFFD3_0293, 32'hFFFF_FFFD, "I-Type Negative Value: addi x5, x6, -3" ); //We should see F copied 20 times, with -3 remaining
    check(32'h00C1_8213, 32'h0000_000C, "I-Type Positive Value: addi x4, x3, 12"); //Same idea, but now it's 0s copied over, so 0
    check(32'h7FF0_8193, 32'h0000_07FF, "I-Type Max Positive Value: addi x3, x1, 2047"); 
    check(32'h8005_8513, 32'hFFFF_F800, "I-Type Min Negative Value: addi x10, x11, -2048"); 
    check(32'h0031_2383, 32'h0000_0003, "I-Type Postive Load: lw x7, 3(x2)"); //This sends x2 +3 to the data memory address but here it functions like addi

    //U-Type - imm[31:12] 
    check(32'hFFFF_F2B7, 32'hFFFF_F000, "U-Type LUI Test: lui x5, 0xFFFFF"); //The immediate stays and the instruction shifts left, resulting in 12 zeroes
    check(32'h8000_01B7, 32'h8000_0000, "U-Type LUI Upper Bit Test: lui x3, 0x80000"); 
    check(32'h1234_5397, 32'h1234_5000, "U-Type AUIPC Test: auipc x7, 0x12345"); 

    //S-Type - imm[31:25], imm[11:7]
    check(32'h0073_2A23, 32'h0000_0014, "S-Type Store Word Test: sw x7, 20(x6)"); //Binary of Instruction: 0000 0000 0111 0011 0010 1010 0010 0011
    check(32'hFE52_1B23, 32'hFFFF_FFF6, "S-Type Negative Store Half Test: sw x5, -10(x4)"); //Binary of Instruction: 1111 1110 0101 0010 0001 1011 0010 0011
    check(32'h0231_0923, 32'h0000_0032,"S-Type Store Byte Test: sb x3, 50(x2)"); 

    //B-Type - imm[12], imm[11], imm[10:5], imm[4:1] (Test all branch instructions)
    check(32'h0053_0463, 32'h0000_0008,"B-Type Branch Equal Test: beq x6, x5, 8");

    //J-Type - imm[20], imm[10:1], imm[11],imm[19:12],imm[1]
    //Just for note, this is probably the hardest one to figure out
    check(32'h0040_016F, 32'h0000_0004, "J-Type JAL Test: jal x2, 4"); //Instruction Binary: 0000 0000 0100 0000 0000 0001 0110 1111
    check(32'hFF9F_F16F, 32'hFFFF_FFF8, "J-Type JAL Test: jal x2, -8"); //Instruction Binary: 1111 1111 1001 1111 1111 0001 0110 1111

    //R-Type (Default)
    check(32'h0011_01B3, 32'd0, "R-Type Test: add x3, x2, x1"); //It should default to zero
    check(32'h1233_5669, 32'd0, "Default Test: Unknown Opcode"); //Instruction Binary: 1111 1111 1001 1111 1111 0001 0110 1111

    $display("****************************************************************************");
    if (error == 0) $display("All %0d tests passed!", pass); 
    else $display("%0d tests failed.", error); 
    #10;
    $finish; 
end
endmodule
