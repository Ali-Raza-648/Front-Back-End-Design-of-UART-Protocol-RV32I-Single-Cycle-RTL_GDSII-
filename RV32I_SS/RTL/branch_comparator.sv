`include "rv_summery.svh"
module branch_comparator(
    input logic [31:0] rs1,rs2,
    input logic [2:0] func3,
    input logic [6:0] Alu_Op,
    output logic br_taken
);

func3_branch_use [2:0] func3_b;

assign func3_b = func3_branch_use'(func3);

always_comb begin
    if (Alu_Op == 7'b1100011) begin
        case (func3_b)
            BEQ: br_taken = (rs1 == rs2);
            BNE: br_taken = (rs1 != rs2);
            BLT: br_taken = ($signed(rs1) < $signed(rs2));
            BGE : br_taken = ($signed(rs1) >= $signed(rs2));
            BLTU: br_taken = rs1 < rs2;
            BGEU: br_taken = rs1 >= rs2;
            default: begin
                br_taken = 0;
            end
        endcase
    end else begin
        br_taken = 0;
    end
end 

endmodule