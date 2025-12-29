module datapath(
    input logic clk,
    input logic reset_n,
    input logic [31:0] instruction,
    input logic [31:0] mem_read,    
    output logic [31:0] final_out
);

logic [11:0] inst_addr,pc_address;
logic [31:0] operand_a,operand_b,imm_operand,mux_b_output,mux_a_output;
logic ALUSrc,RegWrite;
logic MemRead,MemWrite,MemToReg;
logic [6:0] Alu_Op; 
logic [31:0] alu_result,one_more;
logic jump,ALUSrc_JR; 
logic br_taken;

pc_mux PC_MUX(.addr(inst_addr + 12'd4),.alu_offset(alu_result[11:0]),.jump(jump),.br_taken(br_taken),
              .pc_address(pc_address));

program_counter PC(.reset_n(reset_n),.clk(clk),.next_inst_adder(pc_address),.inst_addr(inst_addr));

// instruction_memory #(.IMEM_DEPTH(4096)) INST_MEM(.inst_addr(inst_addr),.instruction(instruction));

controller CTRL (.opcode(instruction[6:0]),.RegWrite(RegWrite),.ALUSrc(ALUSrc),
                 .MemRead(MemRead),.MemWrite(MemWrite),.MemToReg(MemToReg),.jump(jump),.ALUSrc_JR(ALUSrc_JR),
                 .Alu_Op(Alu_Op));

register_file #(.REGF_WIDTH(32)) REGF(.RegWrite(RegWrite),.clk(clk),.rs1_ad(instruction[19:15]),
                .rs2_ad(instruction[24:20]),.rd_ad(instruction[11:7]),.alu_result(final_out),.rs1(operand_a),
                .rs2(operand_b));                

imm_gen IMM_G(.instruction(instruction),.imm_operand(imm_operand));

branch_comparator BR_HANDL(.rs1(operand_a),.rs2(operand_b),.func3(instruction[14:12]),
                          .Alu_Op(Alu_Op),.br_taken(br_taken));

mux_2x1 OP_A_MUX(.rs2(operand_a),.imm({20'b0,inst_addr[11:0]}),.ALUSrc(ALUSrc_JR),.operand_b(mux_a_output));

mux_2x1 OP_B_MUX(.rs2(operand_b),.imm(imm_operand),.ALUSrc(ALUSrc),.operand_b(mux_b_output));

alu #(.ALU_WIDTH(32)) ALU(.operand_a(mux_a_output),.operand_b(mux_b_output),.opcode(Alu_Op),
                          .func7(instruction[31:25]),.func3(instruction[14:12]),.result(alu_result));

// data_memory D_MEM(.address(alu_result[11:0]),.write_data(operand_b),.MemRead(MemRead),.MemWrite(MemWrite),
//                 .clk(clk),.func3(instruction[14:12]),.read_data(mem_read));

mux_2x1 rd_4(.rs2(alu_result),.imm({20'b0,{inst_addr + 12'd4}}),.ALUSrc(jump),.operand_b(one_more));               

last_mux MUX_3_1(.mem_read(mem_read),.alu_result(one_more),.MemToReg(MemToReg),.final_out(final_out));
    
endmodule
