`include "rv_summery.svh"
module imm_gen(
    input logic [31:0] instruction,
    output logic [31:0] imm_operand
);

logic[2:0] func3 = instruction[14:12];

all_opcodes [6:0] opcode;

assign opcode = all_opcodes'(instruction[6:0]);

always_comb begin
    case (opcode)
        R_TYPE: imm_operand = 32'b0;
        I_TYPE: begin  
           case (func3)
            3'b001: imm_operand = {20'b0,instruction[31:20]};
            3'b101: imm_operand = {20'b0,instruction[31:20]};
            default: begin
                imm_operand = {{20{instruction[31]}},instruction[31:20]};
            end
           endcase
        end
        I_LOAD: imm_operand = {{20{instruction[31]}},instruction[31:20]};
        I_JALR: imm_operand = {{20{instruction[31]}},instruction[31:20]};
        S_TYPE: imm_operand = {{20{instruction[31]}},{instruction[31:25],instruction[11:7]}};
        J_TYPE: imm_operand = {{11{instruction[31]}},{instruction[31], instruction[19:12], instruction[20], instruction[30:21]},1'b0};
        B_TYPE: imm_operand = {{19{instruction[31]}},{instruction[31], instruction[7], instruction[30:25], instruction[11:8]},1'b0};
        U_LUI: imm_operand = {instruction[31:12],12'b0};
        U_AUIPC: imm_operand = {instruction[31:12],12'b0};
    endcase
end

endmodule